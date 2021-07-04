From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPackages.FixCursorHold: init at 2021-04-16
Date: Sun, 04 Jul 2021 22:24:46 +0000
Message-ID: <129264.c873674015@nixpkgs.nixlore.dev>
In-Reply-To: <129264@nixpkgs.nixlore.dev>
References: <129264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129264#issuecomment-873674015
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129264` at 5f8340af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.FixCursorHold-nvim
- vimPlugins.LeaderF
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.compe-tabnine
- vimPlugins.compe-tmux
- vimPlugins.completion-buffers
- vimPlugins.completion-nvim
- vimPlugins.completion-tabnine
- vimPlugins.completion-treesitter
- vimPlugins.deol-nvim
- vimPlugins.diffview-nvim
- vimPlugins.fern-vim
- vimPlugins.formatter-nvim
- vimPlugins.ghcid
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.indent-blankline-nvim
- vimPlugins.indent-blankline-nvim-lua
- vimPlugins.kotlin-vim
- vimPlugins.lf-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.neogit
- vimPlugins.neorg
- vimPlugins.neovim-fuzzy
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-highlite
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-nonicons
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.registers-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-dirvish
- vimPlugins.vim-erlang-compiler
- vimPlugins.vim-erlang-omnicomplete
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-sneak
- vimPlugins.vim-startuptime
- vimPlugins.vim-terraform
- vimPlugins.vim-visual-multi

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

Result of `nixpkgs-review pr 129264` at 5f8340af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- vimPlugins.telescope-fzy-native-nvim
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
