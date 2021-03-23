From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-bufferline-lua: init at 2021-03-22
Date: Tue, 23 Mar 2021 23:36:11 +0000
Message-ID: <117414.c805350672@nixpkgs.nixlore.dev>
In-Reply-To: <117414@nixpkgs.nixlore.dev>
References: <117414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117414#issuecomment-805350672
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117414` at 1e2bd7cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe

--------

Result of `nixpkgs-review pr 117414` at 1e2bd7cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.denite-nvim
- vimPlugins.falcon
- vimPlugins.gitsigns-nvim
- vimPlugins.hop-nvim
- vimPlugins.lf-vim
- vimPlugins.lualine-nvim
- vimPlugins.minimap-vim
- vimPlugins.neogit
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.packer-nvim
- vimPlugins.playground
- vimPlugins.sonokai
- vimPlugins.tagbar
- vimPlugins.vim-commentary
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-lsc
- vimPlugins.vim-obsession
- vimPlugins.vim-snippets
- vimPlugins.vim-startuptime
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
