From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add todo-comments-nvim
Date: Sun, 16 May 2021 14:16:19 +0000
Message-ID: <123244.c841823694@nixpkgs.nixlore.dev>
In-Reply-To: <123244@nixpkgs.nixlore.dev>
References: <123244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123244#issuecomment-841823694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123244` at b03173bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages built successfully:

- spacevim
- vimPlugins.aniseed
- vimPlugins.awesome-vim-colorschemes
- vimPlugins.chadtree
- vimPlugins.conjure
- vimPlugins.denite-nvim
- vimPlugins.lispdocs-nvim
- vimPlugins.neogit
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-gdb
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.packer-nvim
- vimPlugins.tagbar
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.todo-comments-nvim
- vimPlugins.trouble-nvim
- vimPlugins.undotree
- vimPlugins.vim-clap
- vimPlugins.vim-css-color
- vimPlugins.vim-elixir
- vimPlugins.vim-go
- vimPlugins.vim-quickrun
- vimPlugins.vimspector
- vimPlugins.which-key-nvim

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

Result of `nixpkgs-review pr 123244` at b03173bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
