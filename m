From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-markdown-toc: init at 2021-03-02
Date: Sun, 11 Apr 2021 19:02:22 +0000
Message-ID: <119169.c817356188@nixpkgs.nixlore.dev>
In-Reply-To: <119169@nixpkgs.nixlore.dev>
References: <119169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119169#issuecomment-817356188
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119169` at 4ad68316 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe

--------

Result of `nixpkgs-review pr 119169` at 4ad68316 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.ansible-vim
- vimPlugins.auto-session
- vimPlugins.chadtree
- vimPlugins.defx-nvim
- vimPlugins.echodoc-vim
- vimPlugins.galaxyline-nvim
- vimPlugins.git-blame-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.julia-vim
- vimPlugins.kotlin-vim
- vimPlugins.lsp-status-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.mkdx
- vimPlugins.ncm2-ultisnips
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-ts-rainbow
- vimPlugins.plantuml-syntax
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.sideways-vim
- vimPlugins.sonokai
- vimPlugins.telescope-nvim
- vimPlugins.ultisnips
- vimPlugins.vim-elixir
- vimPlugins.vim-fugitive
- vimPlugins.vim-illuminate
- vimPlugins.vim-markdown-toc
- vimPlugins.vim-racket
- vimPlugins.vim-tpipeline
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vimux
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
