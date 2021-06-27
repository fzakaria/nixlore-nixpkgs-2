From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.neorg: init at 2021-06-26
Date: Sun, 27 Jun 2021 05:51:18 +0000
Message-ID: <128275.c869106193@nixpkgs.nixlore.dev>
In-Reply-To: <128275@nixpkgs.nixlore.dev>
References: <128275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128275#issuecomment-869106193
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128275` at 8ca4f6c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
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

Result of `nixpkgs-review pr 128275` at 8ca4f6c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.LeaderF
- vimPlugins.chadtree
- vimPlugins.coc-fzf
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.friendly-snippets
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.hop-nvim
- vimPlugins.lf-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.lsp_extensions-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.neoformat
- vimPlugins.neogit
- vimPlugins.neorg
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-dap
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-rainbow
- vimPlugins.sideways-vim
- vimPlugins.snap
- vimPlugins.tagbar
- vimPlugins.taskwiki
- vimPlugins.trouble-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-floaterm
- vimPlugins.vim-go
- vimPlugins.vim-snippets
- vimPlugins.vim-ultest
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.which-key-nvim
- vimPlugins.zig-vim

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
