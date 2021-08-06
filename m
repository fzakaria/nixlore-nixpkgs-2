From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim_context_vt: init at 2021-08-03
Date: Fri, 06 Aug 2021 04:45:20 +0000
Message-ID: <132846.c893997215@nixpkgs.nixlore.dev>
In-Reply-To: <132846@nixpkgs.nixlore.dev>
References: <132846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132846#issuecomment-893997215
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132846` at 8ddb0570 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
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

Result of `nixpkgs-review pr 132846` at 8ddb0570 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.friendly-snippets
- vimPlugins.gitsigns-nvim
- vimPlugins.indent-blankline-nvim
- vimPlugins.lightline-bufferline
- vimPlugins.lsp_signature-nvim
- vimPlugins.neco-vim
- vimPlugins.neoformat
- vimPlugins.nvim-highlite
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-notify
- vimPlugins.nvim_context_vt
- vimPlugins.packer-nvim
- vimPlugins.sql-nvim
- vimPlugins.swift-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.todo-comments-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.trouble-nvim
- vimPlugins.twilight-nvim
- vimPlugins.vim-bazel
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-fugitive
- vimPlugins.vim-maktaba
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
