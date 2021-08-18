From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.tagalong-vim: init at 2021-06-28
Date: Wed, 18 Aug 2021 08:30:11 +0000
Message-ID: <134586.c900925180@nixpkgs.nixlore.dev>
In-Reply-To: <134586@nixpkgs.nixlore.dev>
References: <134586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134586#issuecomment-900925180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134586` at d15fde0d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.dart-vim-plugin
- vimPlugins.deol-nvim
- vimPlugins.fzf-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.lightspeed-nvim
- vimPlugins.luasnip
- vimPlugins.neco-vim
- vimPlugins.neogit
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dap
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-ts-context-commentstring
- vimPlugins.nvim-ts-rainbow
- vimPlugins.refactoring-nvim
- vimPlugins.sql-nvim
- vimPlugins.tagalong-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.vim-devicons
- vimPlugins.vim-fugitive
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-oscyank
- vimPlugins.vimtex
- vimPlugins.wilder-nvim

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

Result of `nixpkgs-review pr 134586` at d15fde0d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
