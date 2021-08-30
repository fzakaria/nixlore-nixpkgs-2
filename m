From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix packer
Date: Mon, 30 Aug 2021 01:33:06 +0000
Message-ID: <136131.c907942679@nixpkgs.nixlore.dev>
In-Reply-To: <136131@nixpkgs.nixlore.dev>
References: <136131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136131#issuecomment-907942679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136131` at f5b3ba46 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- spacevim
- vimPlugins.telescope-fzf-native-nvim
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

Result of `nixpkgs-review pr 136131` at f5b3ba46 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.direnv-vim <https://gist.github.com/19fdd869d0c767463c379d2473ed6358>
- vimPlugins.minimap-vim <https://gist.github.com/7275f0c9776e3f719681db9804a93f76>

  311 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vimPlugins.BetterLua-vim
- vimPlugins.BufOnly-vim
- vimPlugins.Coqtail
- vimPlugins.DoxygenToolkit-vim
- vimPlugins.FixCursorHold-nvim
- vimPlugins.LanguageTool-nvim
- vimPlugins.LeaderF
- vimPlugins.Recover-vim
- vimPlugins.Shade-nvim
- vimPlugins.Spacegray-vim
- vimPlugins.SudoEdit-vim
- vimPlugins.Vundle-vim
- vimPlugins.YUNOcommit-vim
- vimPlugins.YankRing-vim
- vimPlugins.a-vim
- vimPlugins.ack-vim
- vimPlugins.aerial-nvim
- vimPlugins.alchemist-vim
- vimPlugins.ale
- vimPlugins.arcanist-vim
- vimPlugins.argtextobj-vim
- vimPlugins.async-vim
- vimPlugins.asyncomplete-vim
- vimPlugins.auto-session
- vimPlugins.autoload_cscope-vim
- vimPlugins.barbar-nvim
- vimPlugins.bats-vim
- vimPlugins.bclose-vim
- vimPlugins.bracey-vim
- vimPlugins.bufdelete-nvim
- vimPlugins.bufferline-nvim
- vimPlugins.calendar-vim
- vimPlugins.caw-vim
- vimPlugins.chadtree
- vimPlugins.changeColorScheme-vim
- vimPlugins.clever-f-vim
- vimPlugins.cmd-parser-nvim
- vimPlugins.cmp-buffer
- vimPlugins.cmp-calc
- vimPlugins.cmp-emoji
- vimPlugins.cmp-nvim-lsp
- vimPlugins.cmp-nvim-lua
- vimPlugins.cmp-path
- vimPlugins.cmp-vsnip
- vimPlugins.cmp_luasnip
- vimPlugins.coc-lua
- vimPlugins.coc-nvim
- vimPlugins.codi-vim
- vimPlugins.colorbuddy-nvim
- vimPlugins.committia-vim
- vimPlugins.compe-tmux
- vimPlugins.concealedyank-vim
- vimPlugins.conflict-marker-vim
- vimPlugins.context_filetype-vim
- vimPlugins.coq-vim
- vimPlugins.cosco-vim
- vimPlugins.csv-vim
- vimPlugins.ctrlp-vim
- vimPlugins.defx-nvim
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.devdocs-vim
- vimPlugins.diffview-nvim
- vimPlugins.echodoc-vim
- vimPlugins.edge
- vimPlugins.editorconfig-nvim
- vimPlugins.elvish-vim
- vimPlugins.ensime-vim
- vimPlugins.far-vim
- vimPlugins.fcitx-vim
- vimPlugins.feline-nvim
- vimPlugins.fennel-vim
- vimPlugins.fern-vim
- vimPlugins.float-preview-nvim
- vimPlugins.floating-nvim
- vimPlugins.formatter-nvim
- vimPlugins.friendly-snippets
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.fwatch-nvim
- vimPlugins.fzf-checkout-vim
- vimPlugins.fzf-lsp-nvim
- vimPlugins.fzf-vim
- vimPlugins.galaxyline-nvim
- vimPlugins.gen_tags-vim
- vimPlugins.gentoo-syntax
- vimPlugins.gina-vim
- vimPlugins.git-blame-nvim
- vimPlugins.git-messenger-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitignore-vim
- vimPlugins.gitlinker-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.gleam-vim
- vimPlugins.glow-nvim
- vimPlugins.goyo-vim
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.gundo-vim
- vimPlugins.gv-vim
- vimPlugins.hologram-nvim
- vimPlugins.hoon-vim
- vimPlugins.hop-nvim
- vimPlugins.i3config-vim
- vimPlugins.iceberg-vim
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.incsearch-vim
- vimPlugins.indent-blankline-nvim
- vimPlugins.investigate-vim
- vimPlugins.is-vim
- vimPlugins.jdaddy-vim
- vimPlugins.jellybeans-vim
- vimPlugins.jq-vim
- vimPlugins.kommentary
- vimPlugins.lalrpop-vim
- vimPlugins.lazygit-nvim
- vimPlugins.lean-vim
- vimPlugins.lens-vim
- vimPlugins.lessspace-vim
- vimPlugins.lexima-vim
- vimPlugins.lf-vim
- vimPlugins.lightline-gruvbox-vim
- vimPlugins.lightline-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.limelight-vim
- vimPlugins.lir-nvim
- vimPlugins.lispdocs-nvim
- vimPlugins.lsp-colors-nvim
- vimPlugins.lsp-rooter-nvim
- vimPlugins.lsp-status-nvim
- vimPlugins.lsp_extensions-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lush-nvim
- vimPlugins.markdown-preview-nvim
- vimPlugins.matchit-zip
- vimPlugins.mattn-calendar-vim
- vimPlugins.moonlight-nvim
- vimPlugins.ncm2-neoinclude
- vimPlugins.ncm2-neosnippet
- vimPlugins.ncm2-ultisnips
- vimPlugins.neco-vim
- vimPlugins.neocomplete-vim
- vimPlugins.neodark-vim
- vimPlugins.neogit
- vimPlugins.neoinclude-vim
- vimPlugins.neomru-vim
- vimPlugins.neorg
- vimPlugins.neoscroll-nvim
- vimPlugins.neosnippet-vim
- vimPlugins.neovim-ayu
- vimPlugins.neoyank-vim
- vimPlugins.neuron-vim
- vimPlugins.nginx-vim
- vimPlugins.nim-vim
- vimPlugins.nlua-nvim
- vimPlugins.nnn-vim
- vimPlugins.nord-nvim
- vimPlugins.nterm-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.numb-nvim
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-cmp
- vimPlugins.nvim-colorizer-lua
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-gps
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-hs-vim
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-notify
- vimPlugins.nvim-terminal-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-whichkey-setup-lua
- vimPlugins.nvimdev-nvim
- vimPlugins.onedark-nvim
- vimPlugins.onedark-vim
- vimPlugins.open-browser-github-vim
- vimPlugins.open-browser-vim
- vimPlugins.packer-nvim
- vimPlugins.palenight-vim
- vimPlugins.pears-nvim
- vimPlugins.peskcolor-vim
- vimPlugins.pig-vim
- vimPlugins.plenary-nvim
- vimPlugins.popup-nvim
- vimPlugins.presence-nvim
- vimPlugins.quickfix-reflector-vim
- vimPlugins.rainbow_parentheses-vim
- vimPlugins.random-vim
- vimPlugins.range-highlight-nvim
- vimPlugins.ranger-vim
- vimPlugins.readline-vim
- vimPlugins.refactoring-nvim
- vimPlugins.registers-nvim
- vimPlugins.riv-vim
- vimPlugins.rspec-vim
- vimPlugins.rust-tools-nvim
- vimPlugins.rust-vim
- vimPlugins.sad-vim
- vimPlugins.scrollbar-nvim
- vimPlugins.semantic-highlight-vim
- vimPlugins.seoul256-vim
- vimPlugins.shabadou-vim
- vimPlugins.sideways-vim
- vimPlugins.skim-vim
- vimPlugins.sky-color-clock-vim
- vimPlugins.smartpairs-vim
- vimPlugins.snippets-nvim
- vimPlugins.sonokai
- vimPlugins.sourcemap-vim
- vimPlugins.specs-nvim
- vimPlugins.splice-vim
- vimPlugins.split-term-vim
- vimPlugins.splitjoin-vim
- vimPlugins.sql-nvim
- vimPlugins.starsearch-vim
- vimPlugins.suda-vim
- vimPlugins.swift-vim
- vimPlugins.symbols-outline-nvim
- vimPlugins.taboo-vim
- vimPlugins.tabpagebuffer-vim
- vimPlugins.tagalong-vim
- vimPlugins.tagbar
- vimPlugins.taglist-vim
- vimPlugins.targets-vim
- vimPlugins.telescope-dap-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-project-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.tender-vim
- vimPlugins.termwrapper-nvim
- vimPlugins.thesaurus_query-vim
- vimPlugins.thumbnail-vim
- vimPlugins.tmux-complete-vim
- vimPlugins.todo-comments-nvim
- vimPlugins.todo-txt-vim
- vimPlugins.toggleterm-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.traces-vim
- vimPlugins.train-nvim
- vimPlugins.trouble-nvim
- vimPlugins.tslime-vim
- vimPlugins.twilight-nvim
- vimPlugins.ultisnips
- vimPlugins.unicode-vim
- vimPlugins.unite-vim
- vimPlugins.utl-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vader-vim
- vimPlugins.verilog_systemverilog-vim
- vimPlugins.vim-android
- vimPlugins.vim-capslock
- vimPlugins.vim-clap
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-dadbod-ui
- vimPlugins.vim-elixir
- vimPlugins.vim-flog
- vimPlugins.vim-fugitive
- vimPlugins.vim-git
- vimPlugins.vim-jinja
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-mucomplete
- vimPlugins.vim-plug
- vimPlugins.vim-rhubarb
- vimPlugins.vim-sandwich
- vimPlugins.vim-snippets
- vimPlugins.vim-textobj-variable-segment
- vimPlugins.vim-tpipeline
- vimPlugins.vim-twiggy
- vimPlugins.vim-unimpaired
- vimPlugins.vim-wakatime
- vimPlugins.vimade
- vimPlugins.vimfiler-vim
- vimPlugins.vimproc-vim
- vimPlugins.vimshell-vim
- vimPlugins.vimtex
- vimPlugins.vimway-lsp-diag-nvim
- vimPlugins.vissort-vim
- vimPlugins.vista-vim
- vimPlugins.wal-vim
- vimPlugins.which-key-nvim
- vimPlugins.wilder-nvim
- vimPlugins.wildfire-vim
- vimPlugins.wmgraphviz-vim
- vimPlugins.wombat256-vim
- vimPlugins.wstrip-vim
- vimPlugins.xterm-color-table-vim
- vimPlugins.yats-vim
- vimPlugins.zeavim-vim
- vimPlugins.zig-vim
- vimPlugins.zoomwintab-vim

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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
