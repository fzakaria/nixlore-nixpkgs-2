From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add twilight.nvim to vimPlugins
Date: Wed, 14 Jul 2021 22:07:51 +0000
Message-ID: <130219.c880241790@nixpkgs.nixlore.dev>
In-Reply-To: <130219@nixpkgs.nixlore.dev>
References: <130219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130219#issuecomment-880241790
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130219` at 902ee0f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.completion-treesitter
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.falcon
- vimPlugins.formatter-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.hop-nvim
- vimPlugins.lf-vim
- vimPlugins.lush-nvim
- vimPlugins.minimap-vim
- vimPlugins.neogit
- vimPlugins.neorg
- vimPlugins.nerdtree
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.playground
- vimPlugins.rust-tools-nvim
- vimPlugins.semshi
- vimPlugins.tabnine-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.twilight-nvim
- vimPlugins.vim-airline-themes
- vimPlugins.vim-capslock
- vimPlugins.vim-floaterm
- vimPlugins.vim-mundo
- vimPlugins.vimspector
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
--------

Result of `nixpkgs-review pr 130219` at 902ee0f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
- vimPlugins.telescope-fzy-native-nvim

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
