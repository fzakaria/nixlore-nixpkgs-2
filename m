From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.crates-nvim: init at 2021-09-03
Date: Fri, 27 Aug 2021 13:19:34 +0000
Message-ID: <135902.c907197664@nixpkgs.nixlore.dev>
In-Reply-To: <135902@nixpkgs.nixlore.dev>
References: <135902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135902#issuecomment-907197664
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135902` at 56423701 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 135902` at 56423701 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  88 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.LeaderF
- vimPlugins.ale
- vimPlugins.auto-session
- vimPlugins.bufferline-nvim
- vimPlugins.chadtree
- vimPlugins.cmp-buffer
- vimPlugins.cmp-calc
- vimPlugins.cmp-emoji
- vimPlugins.cmp-nvim-lsp
- vimPlugins.cmp-nvim-lua
- vimPlugins.cmp-path
- vimPlugins.cmp-vsnip
- vimPlugins.cmp_luasnip
- vimPlugins.coc-lua
- vimPlugins.compe-tmux
- vimPlugins.crates-nvim
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.edge
- vimPlugins.formatter-nvim
- vimPlugins.friendly-snippets
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.gv-vim
- vimPlugins.indent-blankline-nvim
- vimPlugins.kommentary
- vimPlugins.lightspeed-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.lush-nvim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neorg
- vimPlugins.neoscroll-nvim
- vimPlugins.neovim-ayu
- vimPlugins.nterm-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-cmp
- vimPlugins.nvim-compe
- vimPlugins.nvim-gps
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-notify
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onedark-nvim
- vimPlugins.packer-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.sonokai
- vimPlugins.sql-nvim
- vimPlugins.tagbar
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.toggleterm-nvim
- vimPlugins.ultisnips
- vimPlugins.vim-capslock
- vimPlugins.vim-clap
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-elixir
- vimPlugins.vim-flog
- vimPlugins.vim-fugitive
- vimPlugins.vim-jinja
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-rhubarb
- vimPlugins.vim-tpipeline
- vimPlugins.vim-twiggy
- vimPlugins.vim-unimpaired
- vimPlugins.vim-wakatime
- vimPlugins.vimade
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
