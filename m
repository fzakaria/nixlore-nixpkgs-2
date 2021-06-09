From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gleam-vim: init at 2020-06-24
Date: Wed, 09 Jun 2021 06:56:58 +0000
Message-ID: <126314.c857437958@nixpkgs.nixlore.dev>
In-Reply-To: <126314@nixpkgs.nixlore.dev>
References: <126314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126314#issuecomment-857437958
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126314` at 453ea21b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- tests.vim.nvim_via_override-test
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

Result of `nixpkgs-review pr 126314` at 453ea21b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  52 packages built successfully:

- spacevim
- tests.vim.nvim_via_override-test
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.command-t
- vimPlugins.completion-treesitter
- vimPlugins.conjure
- vimPlugins.diffview-nvim
- vimPlugins.edge
- vimPlugins.gitsigns-nvim
- vimPlugins.gleam-vim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.indent-blankline-nvim-lua
- vimPlugins.julia-vim
- vimPlugins.lean-vim
- vimPlugins.lsp_signature-nvim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neogit
- vimPlugins.nnn-vim
- vimPlugins.nord-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-gdb
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.packer-nvim
- vimPlugins.sideways-vim
- vimPlugins.sonokai
- vimPlugins.splitjoin-vim
- vimPlugins.ultisnips
- vimPlugins.vim-airline
- vimPlugins.vim-autoformat
- vimPlugins.vim-clap
- vimPlugins.vim-gitgutter
- vimPlugins.vim-lsp
- vimPlugins.vim-qf
- vimPlugins.vim-rooter
- vimPlugins.vim-smt2
- vimPlugins.vim-ultest
- vimPlugins.vim-xtabline
- vimPlugins.vimspector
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
