From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: fix branch, add jellybeans-nvim, rust-tools-nvim
Date: Tue, 06 Apr 2021 17:35:10 +0000
Message-ID: <118674.c814303365@nixpkgs.nixlore.dev>
In-Reply-To: <118674@nixpkgs.nixlore.dev>
References: <118674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118674#issuecomment-814303365
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118674` at fbebdfe9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  83 packages built successfully:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.ale
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-explorer
- vimPlugins.coc-nvim
- vimPlugins.compe-tabnine
- vimPlugins.conjure
- vimPlugins.dart-vim-plugin
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.editorconfig-vim
- vimPlugins.galaxyline-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.hop-nvim
- vimPlugins.jellybeans-nvim
- vimPlugins.julia-vim
- vimPlugins.lsp-status-nvim
- vimPlugins.lualine-nvim
- vimPlugins.minimap-vim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neogit
- vimPlugins.neosnippet-snippets
- vimPlugins.nerdcommenter
- vimPlugins.nerdtree-git-plugin
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-highlite
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-peekup
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.tcomment_vim
- vimPlugins.telescope-nvim
- vimPlugins.ultisnips
- vimPlugins.undotree
- vimPlugins.vim-autoformat
- vimPlugins.vim-choosewin
- vimPlugins.vim-clap
- vimPlugins.vim-crates
- vimPlugins.vim-dadbod
- vimPlugins.vim-eunuch
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-hexokinase
- vimPlugins.vim-illuminate
- vimPlugins.vim-javascript
- vimPlugins.vim-jsdoc
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-oscyank
- vimPlugins.vim-projectionist
- vimPlugins.vim-racer
- vimPlugins.vim-rhubarb
- vimPlugins.vim-sleuth
- vimPlugins.vim-snippets
- vimPlugins.vim-startify
- vimPlugins.vim-test
- vimPlugins.vim-tmux-focus-events
- vimPlugins.vim-vsnip
- vimPlugins.vim-which-key
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vista-vim
- vimPlugins.zephyr-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
--------

Result of `nixpkgs-review pr 118674` at fbebdfe9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- vimPlugins.vim-clap
- vimPlugins.vim-hexokinase

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
