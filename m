From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-wordmotion: init at 2021-04-25
Date: Fri, 21 May 2021 17:20:34 +0000
Message-ID: <123907.c846116639@nixpkgs.nixlore.dev>
In-Reply-To: <123907@nixpkgs.nixlore.dev>
References: <123907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123907#issuecomment-846116639
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123907` at 2a215dc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 123907` at 2a215dc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  65 packages built successfully:

- spacevim
- vimPlugins.LeaderF
- vimPlugins.Recover-vim
- vimPlugins.YouCompleteMe
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.diffview-nvim
- vimPlugins.dracula-vim
- vimPlugins.edge
- vimPlugins.friendly-snippets
- vimPlugins.gruvbox-community
- vimPlugins.hologram-nvim
- vimPlugins.julia-vim
- vimPlugins.lsp-status-nvim
- vimPlugins.lualine-nvim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neogit
- vimPlugins.nnn-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.packer-nvim
- vimPlugins.registers-nvim
- vimPlugins.rnvimr
- vimPlugins.sonokai
- vimPlugins.syntastic
- vimPlugins.todo-comments-nvim
- vimPlugins.ultisnips
- vimPlugins.vim-airline
- vimPlugins.vim-airline-themes
- vimPlugins.vim-bazel
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-css-color
- vimPlugins.vim-dadbod
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-illuminate
- vimPlugins.vim-javascript
- vimPlugins.vim-maktaba
- vimPlugins.vim-matchup
- vimPlugins.vim-oscyank
- vimPlugins.vim-quickrun
- vimPlugins.vim-signify
- vimPlugins.vim-test
- vimPlugins.vim-wordmotion
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.which-key-nvim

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
