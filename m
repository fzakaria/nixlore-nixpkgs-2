From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cmp-nvim-lua: init at 2021-08-17
Date: Tue, 17 Aug 2021 18:53:49 +0000
Message-ID: <134479.c900550296@nixpkgs.nixlore.dev>
In-Reply-To: <134479@nixpkgs.nixlore.dev>
References: <134479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134479#issuecomment-900550296
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134479` at b238f496 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.chadtree
- vimPlugins.cmp-nvim-lua
- vimPlugins.coc-nvim
- vimPlugins.deol-nvim
- vimPlugins.fzf-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.lightspeed-nvim
- vimPlugins.luasnip
- vimPlugins.neco-vim
- vimPlugins.neogit
- vimPlugins.nvim-cmp
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-ts-context-commentstring
- vimPlugins.nvim-ts-rainbow
- vimPlugins.refactoring-nvim
- vimPlugins.sql-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.vim-fugitive
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-oscyank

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

Result of `nixpkgs-review pr 134479` at b238f496 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
