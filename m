From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.taboo-vim: init at 2019-08-27
Date: Mon, 19 Jul 2021 19:45:08 +0000
Message-ID: <130653.c882810962@nixpkgs.nixlore.dev>
In-Reply-To: <130653@nixpkgs.nixlore.dev>
References: <130653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130653#issuecomment-882810962
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130653` at f6438e71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 130653` at f6438e71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.aniseed
- vimPlugins.chadtree
- vimPlugins.completion-treesitter
- vimPlugins.conjure
- vimPlugins.diffview-nvim
- vimPlugins.edge
- vimPlugins.gitsigns-nvim
- vimPlugins.indent-blankline-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.sonokai
- vimPlugins.srcery-vim
- vimPlugins.syntastic
- vimPlugins.taboo-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-jinja
- vimPlugins.vim-matchup
- vimPlugins.vim-xtabline
- vimPlugins.vimtex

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
