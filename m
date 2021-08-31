From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-solarized-lua: init at 2021-07-09
Date: Tue, 31 Aug 2021 12:53:55 +0000
Message-ID: <136288.c909209150@nixpkgs.nixlore.dev>
In-Reply-To: <136288@nixpkgs.nixlore.dev>
References: <136288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136288#issuecomment-909209150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136288` at aaf4b86e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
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

Result of `nixpkgs-review pr 136288` at aaf4b86e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.LeaderF
- vimPlugins.auto-session
- vimPlugins.chadtree
- vimPlugins.cmp-nvim-lua
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.feline-nvim
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.fzf-vim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.luasnip
- vimPlugins.lush-nvim
- vimPlugins.neoformat
- vimPlugins.neogit
- vimPlugins.neovim-ayu
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-cmp
- vimPlugins.nvim-compe
- vimPlugins.nvim-gps
- vimPlugins.nvim-solarized-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-web-devicons
- vimPlugins.nvim_context_vt
- vimPlugins.onedark-nvim
- vimPlugins.packer-nvim
- vimPlugins.rust-vim
- vimPlugins.sql-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-fugitive
- vimPlugins.vim-grepper
- vimPlugins.vim-plug
- vimPlugins.vim-visual-multi
- vimPlugins.vim-xkbswitch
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
