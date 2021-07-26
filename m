From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter, nvim-treesitter-textobjects: use 0.5-compat branch
Date: Mon, 26 Jul 2021 12:57:25 +0000
Message-ID: <131569.c886679040@nixpkgs.nixlore.dev>
In-Reply-To: <131569@nixpkgs.nixlore.dev>
References: <131569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131569#issuecomment-886679040
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131569` at ec600821 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.compe-tmux
- vimPlugins.completion-treesitter
- vimPlugins.context_filetype-vim
- vimPlugins.cpsm
- vimPlugins.diffview-nvim
- vimPlugins.editorconfig-vim
- vimPlugins.friendly-snippets
- vimPlugins.fwatch-nvim
- vimPlugins.luasnip
- vimPlugins.ncm2-ultisnips
- vimPlugins.neco-look
- vimPlugins.nord-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-dap-virtual-text
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.packer-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.srcery-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.ultisnips
- vimPlugins.vim-android
- vimPlugins.vim-clap
- vimPlugins.vim-matchup
- vimPlugins.vim-startuptime
- vimPlugins.vimtex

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

Result of `nixpkgs-review pr 131569` at ec600821 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- spacevim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-clap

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
