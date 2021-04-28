From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: fix which-key-nvim branch, add friendly-snippets, vim-code-dark
Date: Wed, 28 Apr 2021 11:53:18 +0000
Message-ID: <121006.c828392381@nixpkgs.nixlore.dev>
In-Reply-To: <121006@nixpkgs.nixlore.dev>
References: <121006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121006#issuecomment-828392381
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121006` at 4309b387 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- spacevim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-hexokinase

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

Result of `nixpkgs-review pr 121006` at 4309b387 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  64 packages built successfully:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.aniseed
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.conjure
- vimPlugins.defx-nvim
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.embark-vim
- vimPlugins.friendly-snippets
- vimPlugins.galaxyline-nvim
- vimPlugins.gentoo-syntax
- vimPlugins.gina-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.julia-vim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lush-nvim
- vimPlugins.neogit
- vimPlugins.nnn-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-dap-virtual-text
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-treesitter
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.ranger-vim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-airline
- vimPlugins.vim-autoformat
- vimPlugins.vim-bazel
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-flog
- vimPlugins.vim-go
- vimPlugins.vim-hexokinase
- vimPlugins.vim-lsc
- vimPlugins.vim-lsp
- vimPlugins.vim-lsp-cxx-highlight
- vimPlugins.vim-maktaba
- vimPlugins.vim-matchup
- vimPlugins.vim-quickrun
- vimPlugins.vim-rails
- vimPlugins.vim-tmux-focus-events
- vimPlugins.vim-wayland-clipboard
- vimPlugins.vimoutliner
- vimPlugins.vimtex
- vimPlugins.vista-vim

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
