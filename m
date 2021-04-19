From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vim-jack-in
Date: Mon, 19 Apr 2021 21:22:37 +0000
Message-ID: <119900.c822794419@nixpkgs.nixlore.dev>
In-Reply-To: <119900@nixpkgs.nixlore.dev>
References: <119900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119900#issuecomment-822794419
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119900` at 3bb0d38d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 119900` at 3bb0d38d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  92 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.auto-session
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
- vimPlugins.git-blame-nvim
- vimPlugins.git-messenger-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-community
- vimPlugins.hop-nvim
- vimPlugins.julia-vim
- vimPlugins.kotlin-vim
- vimPlugins.lightline-bufferline
- vimPlugins.lispdocs-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.minimap-vim
- vimPlugins.ncm2-ultisnips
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
- vimPlugins.vim-beancount
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-cpp-enhanced-highlight
- vimPlugins.vim-dadbod
- vimPlugins.vim-dispatch
- vimPlugins.vim-dispatch-neovim
- vimPlugins.vim-elixir
- vimPlugins.vim-fugitive
- vimPlugins.vim-gitgutter
- vimPlugins.vim-go
- vimPlugins.vim-illuminate
- vimPlugins.vim-jack-in
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-pandoc
- vimPlugins.vim-polyglot
- vimPlugins.vim-rhubarb
- vimPlugins.vim-snippets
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
