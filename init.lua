-- Options

vim.o.termguicolors = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.signcolumn = "yes"
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.swapfile = false
vim.o.expandtab = true
vim.g.mapleader = " "
vim.o.clipboard = "unnamedplus"
vim.o.winborder = "rounded"
vim.o.completeopt = "menu,menuone,noselect"

-- Plugins

vim.pack.add({
  { src = "https://github.com/shaunsingh/nord.nvim" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/nvim-mini/mini.pick" },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/nvim-mini/mini.starter" },
  { src = "https://github.com/romgrk/barbar.nvim" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/hrsh7th/nvim-cmp" },
  { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
})

require("mini.pick").setup({
  window = {
    config = function()
      local height = math.floor(vim.o.lines * 0.6)
      local width = math.floor(vim.o.columns * 0.6)

      return {
        anchor = "NW",
        height = height,
        width = width,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        border = "rounded",
      }
    end,
  },
})
require("mini.starter").setup()
require("barbar").setup()
require("gitsigns").setup()
require("nvim-web-devicons").setup()

require("oil").setup({
  float = {
    padding = 1,
    max_width = math.floor(vim.o.columns * 0.6),
    max_height = math.floor(vim.o.lines * 0.6),
    border = "rounded",
    anchor = "SW",
  },
  delete_to_trash = true,
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
  columns = {
    "icon",
    "filename",
    "size",
  },
})

--Keybinds

vim.keymap.set("n", "<leader>o", ":update<CR> :source<CR>")
vim.keymap.set("n", "<leader>w", ":write<CR>")
vim.keymap.set("n", "<leader>q", ":quit<CR>")
vim.keymap.set("n", "<Tab>", ":bnext<CR>")
vim.keymap.set("n", "<S-Tab>", ":bprevious<CR>")
vim.keymap.set("n", "<C-x>", ":bdelete<CR>")
vim.keymap.set("n", "<leader>f", ":Pick files<CR>")
vim.keymap.set("n", "<leader>h", ":Pick help<CR>")
vim.keymap.set("n", "<leader>g", ":Pick grep<CR>")
vim.keymap.set("n", "<leader>e", require("oil").open_float)
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]])

-- LSP setup

require("mason").setup()

local function on_attach(client, bufnr)
  local map = function(keys, func)
    vim.keymap.set("n", keys, func, { buffer = bufnr })
  end

  map("gd", vim.lsp.buf.definition)
  map("gi", vim.lsp.buf.implementation)
  map("K", vim.lsp.buf.hover)
  map("<leader>lf", vim.lsp.buf.format)
  map("<leader>ca", vim.lsp.buf.code_action)
  map("<leader>rn", vim.lsp.buf.rename)
  -- if client and client.server_capabilities.inlayHintProvider then
  --   vim.lsp.inlay_hint.enable(true)
  -- end
end

local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("lua_ls", {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--header-insertion=iwyu",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
  },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  on_attach = on_attach,
  capabilities = capabilities,
})

-- vim.lsp.config("pyright", {
--   cmd = { "pyright-langserver", "--stdio" },
--   filetypes = { "python" },
--   on_attach = on_attach,
--   capabilities = capabilities,
-- })

vim.lsp.config("pylsp", {
  cmd = { "pylsp" },
  filetypes = { "python" },
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.config("rust-analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  on_attach = on_attach,
  capabilities = capabilities,
})

vim.lsp.enable({ "lua_ls", "clangd", "pylsp", "rust-analyzer", })

-- AutoComplete

local cmp = require("cmp")

cmp.setup({
  completion = {
    autocomplete = {
      require('cmp.types').cmp.TriggerEvent.TextChanged,
      require('cmp.types').cmp.TriggerEvent.TextChangedI },
  },

  window = {
    completion = cmp.config.window.bordered({
      max_height = 10,
      max_width = 50,
    }),
    documentation = cmp.config.window.bordered({
      max_height = 15,
      max_width = 60,
    }),
  },

  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  }),
  formatting = {
    format = function(_, vim_item)
      vim_item.menu = nil
      return vim_item
    end,
  },
  sources = {
    { name = "nvim_lsp", },
  },
})

vim.diagnostic.config({
  virtual_text = false,
  signs = true,
  underline = true,
  update_in_insert = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
    auto_open = false,
    focusable = true,
  },
})

-- Theme setup

vim.g.nord_italic = false
vim.cmd.colorscheme("nord")
vim.cmd("set listchars=tab:»·,space:·")
vim.cmd("set list")
vim.api.nvim_set_hl(0, "Whitespace", { fg = "#616E88" })
vim.api.nvim_set_hl(0, "NonText", { fg = "#616E88" })

require("lualine").setup({
  options = {
    theme = "nord",
    component_separators = "",
    section_separators = { right = "", left = "" },
  },
})
