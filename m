From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-opencl: init at 1.1
Date: Thu, 08 Apr 2021 20:59:31 +0000
Message-ID: <118843.c816192942@nixpkgs.nixlore.dev>
In-Reply-To: <118843@nixpkgs.nixlore.dev>
References: <118843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118843#issuecomment-816192942
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118843` at 51553c53 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 118843` at 51553c53 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages built successfully:

- spacevim
- vimPlugins.SpaceCamp
- vimPlugins.ale
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.coc-explorer
- vimPlugins.completion-nvim
- vimPlugins.ctrlp-py-matcher
- vimPlugins.defx-nvim
- vimPlugins.deoplete-tabnine
- vimPlugins.dracula-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.jellybeans-nvim
- vimPlugins.julia-vim
- vimPlugins.lh-vim-lib
- vimPlugins.lualine-nvim
- vimPlugins.mkdx
- vimPlugins.neogit
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.nvim-whichkey-setup-lua
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-fugitive
- vimPlugins.vim-lsp-cxx-highlight
- vimPlugins.vim-opencl
- vimPlugins.vim-rhubarb
- vimPlugins.vim-rooter
- vimPlugins.vim-swap
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.zig-vim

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
