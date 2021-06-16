From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: presence.nvim -> presence.nvim@main
Date: Wed, 16 Jun 2021 09:33:53 +0000
Message-ID: <127029.c862207797@nixpkgs.nixlore.dev>
In-Reply-To: <127029@nixpkgs.nixlore.dev>
References: <127029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127029#issuecomment-862207797
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127029` at 54c7521b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- spacevim
- vimPlugins.telescope-fzy-native-nvim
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

Result of `nixpkgs-review pr 127029` at 54c7521b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  83 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.LeaderF
- vimPlugins.Spacegray-vim
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.ci_dark
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.conjure
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.diffview-nvim
- vimPlugins.falcon
- vimPlugins.ferret
- vimPlugins.friendly-snippets
- vimPlugins.gina-vim
- vimPlugins.git-blame-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.hologram-nvim
- vimPlugins.indent-blankline-nvim
- vimPlugins.lightline-ale
- vimPlugins.lightline-bufferline
- vimPlugins.lsp_signature-nvim
- vimPlugins.ncm2-ultisnips
- vimPlugins.neogit
- vimPlugins.nlua-nvim
- vimPlugins.nord-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-dap-virtual-text
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-rainbow
- vimPlugins.one-nvim
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.presence-nvim
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.todo-comments-nvim
- vimPlugins.traces-vim
- vimPlugins.trouble-nvim
- vimPlugins.ultisnips
- vimPlugins.vim-clap
- vimPlugins.vim-elixir
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-hardtime
- vimPlugins.vim-illuminate
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-pandoc
- vimPlugins.vim-polyglot
- vimPlugins.vim-ruby
- vimPlugins.vim-snippets
- vimPlugins.vim-terraform
- vimPlugins.vim-tpipeline
- vimPlugins.vim-ultest
- vimPlugins.vim-visual-multi
- vimPlugins.vim-xtabline
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vista-vim
- vimPlugins.zig-vim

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
