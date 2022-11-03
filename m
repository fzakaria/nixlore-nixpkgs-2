From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim tridactyl
Date: Thu, 03 Nov 2022 22:05:32 +0000
Message-ID: <199042.c1302727624@nixpkgs.nixlore.dev>
In-Reply-To: <199042@nixpkgs.nixlore.dev>
References: <199042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199042#issuecomment-1302727624
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Why do you just merge this when multiple packages fail to build with this PR?

Also tested with nixpkgs-review:

Result of `nixpkgs-review pr 199042` run on x86_64-linux

  5 packages failed to build:

- vimPlugins.YouCompleteMe
- vimPlugins.editorconfig-vim
- vimPlugins.flake8-vim
- vimPlugins.python-mode
- vimPlugins.tabnine-vim

  93 packages built:

- vimPlugins.SchemaStore-nvim
- vimPlugins.SpaceVim
- vimPlugins.aerial-nvim
- vimPlugins.ale
- vimPlugins.asyncrun-vim
- vimPlugins.auto-save-nvim
- vimPlugins.bufferline-nvim
- vimPlugins.catppuccin-nvim
- vimPlugins.chad
- vimPlugins.cmp-dictionary
- vimPlugins.cmp-fuzzy-buffer
- vimPlugins.cmp-fuzzy-path
- vimPlugins.cmp-neosnippet
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.conflict-marker-vim
- vimPlugins.coq-artifacts
- vimPlugins.coq-thirdparty
- vimPlugins.coq_nvim
- vimPlugins.deoplete-lsp
- vimPlugins.dracula-nvim
- vimPlugins.editorconfig-nvim
- vimPlugins.fern-vim
- vimPlugins.flit-nvim
- vimPlugins.fuzzy-nvim
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.hop-nvim
- vimPlugins.jsonc-vim
- vimPlugins.lazy-lsp-nvim
- vimPlugins.lean-nvim
- vimPlugins.leap-ast-nvim
- vimPlugins.leap-nvim
- vimPlugins.legendary-nvim
- vimPlugins.lf-vim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.material-nvim
- vimPlugins.mini-nvim
- vimPlugins.ncm2-neosnippet
- vimPlugins.neco-vim
- vimPlugins.neodev-nvim
- vimPlugins.neorg
- vimPlugins.neosnippet-vim
- vimPlugins.neotest-haskell
- vimPlugins.nord-nvim
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-dap-python
- vimPlugins.nvim-gdb
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lint
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-metals
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.octo-nvim
- vimPlugins.omnisharp-extended-lsp-nvim
- vimPlugins.onenord-nvim
- vimPlugins.project-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.registers-nvim
- vimPlugins.satellite-nvim
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-media-files-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.telescope-zoxide
- vimPlugins.vim-bazel
- vimPlugins.vim-closer
- vimPlugins.vim-codefmt
- vimPlugins.vim-commentary
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-illuminate
- vimPlugins.vim-maktaba
- vimPlugins.vim-slime
- vimPlugins.vim-startuptime
- vimPlugins.vim-tpipeline
- vimPlugins.vim-tridactyl
- vimPlugins.vim-vsnip
- vimPlugins.vim-vsnip-integ
- vimPlugins.vim-which-key
- vimPlugins.vimtex
- vimPlugins.virtual-types-nvim
