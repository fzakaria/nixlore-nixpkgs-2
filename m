From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.gina-vim: init at 2020-10-17
Date: Tue, 20 Apr 2021 15:18:11 +0000
Message-ID: <119958.c823359618@nixpkgs.nixlore.dev>
In-Reply-To: <119958@nixpkgs.nixlore.dev>
References: <119958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119958#issuecomment-823359618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119958` at 967c05b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.vim-clap

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
--------

Result of `nixpkgs-review pr 119958` at 967c05b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  98 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.auto-session
- vimPlugins.bufexplorer
- vimPlugins.caw-vim
- vimPlugins.chadtree
- vimPlugins.coc-lua
- vimPlugins.coc-nvim
- vimPlugins.compe-tabnine
- vimPlugins.ctrlp-vim
- vimPlugins.dashboard-nvim
- vimPlugins.denite-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.dracula-vim
- vimPlugins.echodoc-vim
- vimPlugins.emmet-vim
- vimPlugins.falcon
- vimPlugins.fern-vim
- vimPlugins.fzf-vim
- vimPlugins.gina-vim
- vimPlugins.git-blame-nvim
- vimPlugins.git-messenger-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-community
- vimPlugins.hop-nvim
- vimPlugins.julia-vim
- vimPlugins.kotlin-vim
- vimPlugins.lf-vim
- vimPlugins.lightline-bufferline
- vimPlugins.lispdocs-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.minimap-vim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neoformat
- vimPlugins.neogit
- vimPlugins.nerdcommenter
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bqf
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.nvim-whichkey-setup-lua
- vimPlugins.packer-nvim
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.sonokai
- vimPlugins.sql-nvim
- vimPlugins.srcery-vim
- vimPlugins.tcomment_vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-nvim
- vimPlugins.ultisnips
- vimPlugins.unicode-vim
- vimPlugins.vim-airline
- vimPlugins.vim-airline-clock
- vimPlugins.vim-airline-themes
- vimPlugins.vim-autoformat
- vimPlugins.vim-beancount
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-cpp-enhanced-highlight
- vimPlugins.vim-dadbod
- vimPlugins.vim-dispatch
- vimPlugins.vim-elixir
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-gitgutter
- vimPlugins.vim-go
- vimPlugins.vim-illuminate
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-oscyank
- vimPlugins.vim-pandoc
- vimPlugins.vim-polyglot
- vimPlugins.vim-rhubarb
- vimPlugins.vim-snippets
- vimPlugins.vim-tpipeline
- vimPlugins.vim-vsnip
- vimPlugins.vim-which-key
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.zephyr-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
