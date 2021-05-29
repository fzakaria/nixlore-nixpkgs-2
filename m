From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.colorbuddy-nvim: init at 2021-04-16
Date: Sat, 29 May 2021 04:40:34 +0000
Message-ID: <124845.c850768409@nixpkgs.nixlore.dev>
In-Reply-To: <124845@nixpkgs.nixlore.dev>
References: <124845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124845#issuecomment-850768409
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124845` at 035a4ba0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.vim-clap <https://gist.github.com/9307e0a8d4ceef5f25cf03b078a2d4a1>
- vimPlugins.vim-colorschemes <https://gist.github.com/c86fb50c1d643a28e0c29dd454ffac56>

  95 packages built successfully:

- gnvim
- neovim-qt
- neovim-remote
- nvimpager
- spacevim
- vimHugeX (vim_configurable)
- vimPlugins.LeaderF
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.ansible-vim
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.colorbuddy-nvim
- vimPlugins.completion-treesitter
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-lsp
- vimPlugins.deoplete-nvim
- vimPlugins.fern-vim
- vimPlugins.friendly-snippets
- vimPlugins.fzf-lsp-nvim
- vimPlugins.fzf-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.gv-vim
- vimPlugins.lf-vim
- vimPlugins.lightline-vim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lush-nvim
- vimPlugins.minimap-vim
- vimPlugins.mkdx
- vimPlugins.neomake
- vimPlugins.neoterm
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-gdb
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-lsputils
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-pyfold
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onedark-vim
- vimPlugins.packer-nvim
- vimPlugins.pears-nvim
- vimPlugins.playground
- vimPlugins.registers-nvim
- vimPlugins.sideways-vim
- vimPlugins.srcery-vim
- vimPlugins.stan-vim
- vimPlugins.tagbar
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.tender-vim
- vimPlugins.todo-comments-nvim
- vimPlugins.trouble-nvim
- vimPlugins.undotree
- vimPlugins.unicode-vim
- vimPlugins.vim-airline
- vimPlugins.vim-android
- vimPlugins.vim-autoformat
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-gitgutter
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-javascript
- vimPlugins.vim-ninja-feet
- vimPlugins.vim-nix
- vimPlugins.vim-rails
- vimPlugins.vim-test
- vimPlugins.vim-visual-multi
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vimux
- vimPlugins.vista-vim
- vimPlugins.which-key-nvim
- vimacs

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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124845` at 035a4ba0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/80c62bbc081c3e49bcbeb6de89768ddb>

  8 packages built successfully:

- gnvim
- neovim-qt
- neovim-remote
- nvimpager
- spacevim
- vimHugeX (vim_configurable)
- vimPlugins.YouCompleteMe
- vimPlugins.telescope-fzy-native-nvim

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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
