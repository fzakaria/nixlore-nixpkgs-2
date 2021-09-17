From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.futhark-vim: init at 2021-08-24
Date: Fri, 17 Sep 2021 13:51:35 +0000
Message-ID: <138265.c921813777@nixpkgs.nixlore.dev>
In-Reply-To: <138265@nixpkgs.nixlore.dev>
References: <138265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138265#issuecomment-921813777
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138265` at 1df22181 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/f599bb9e5b9d16014d243dd88d585f96>

  4 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:30:14:
```
   |
30 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:30:14:
```
   |
30 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138265` at 1df22181 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/2d3dab1ff792e4a82811be818a11288e>

  86 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Recover-vim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.aurora
- vimPlugins.bufferline-nvim
- vimPlugins.calendar-vim
- vimPlugins.caw-vim
- vimPlugins.chadtree
- vimPlugins.cmp-conjure
- vimPlugins.cmp-nvim-lsp
- vimPlugins.cmp_luasnip
- vimPlugins.compe-tabnine
- vimPlugins.crates-nvim
- vimPlugins.defx-nvim
- vimPlugins.deol-nvim
- vimPlugins.echodoc-vim
- vimPlugins.editorconfig-nvim
- vimPlugins.feline-nvim
- vimPlugins.formatter-nvim
- vimPlugins.friendly-snippets
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.futhark-vim
- vimPlugins.fzf-lsp-nvim
- vimPlugins.fzf-vim
- vimPlugins.gitsigns-nvim
- vimPlugins.goto-preview
- vimPlugins.increment-activator
- vimPlugins.indent-blankline-nvim
- vimPlugins.lightline-bufferline
- vimPlugins.lightspeed-nvim
- vimPlugins.lir-nvim
- vimPlugins.lsp-status-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.ncm2-neosnippet
- vimPlugins.neoformat
- vimPlugins.neogit
- vimPlugins.neomake
- vimPlugins.neosnippet-vim
- vimPlugins.neovim-ayu
- vimPlugins.nerdtree
- vimPlugins.nnn-vim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dap
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-nonicons
- vimPlugins.nvim-spectre
- vimPlugins.onedark-nvim
- vimPlugins.orgmode-nvim
- vimPlugins.packer-nvim
- vimPlugins.papercolor-theme
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.symbols-outline-nvim
- vimPlugins.tabnine-vim
- vimPlugins.telescope-coc-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.toggleterm-nvim
- vimPlugins.vim-autoformat
- vimPlugins.vim-better-whitespace
- vimPlugins.vim-commentary
- vimPlugins.vim-fugitive
- vimPlugins.vim-snippets
- vimPlugins.vim-test
- vimPlugins.vim-twiggy
- vimPlugins.vim-unimpaired
- vimPlugins.vim-vsnip
- vimPlugins.vim-vsnip-integ
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.wilder-nvim
- vimPlugins.zenburn

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:33:14:
```
   |
33 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:33:14:
```
   |
33 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
