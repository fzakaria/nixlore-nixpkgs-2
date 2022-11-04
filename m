From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update
Date: Fri, 04 Nov 2022 16:24:14 +0000
Message-ID: <199466.c1303834896@nixpkgs.nixlore.dev>
In-Reply-To: <199466@nixpkgs.nixlore.dev>
References: <199466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199466#issuecomment-1303834896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have time for that.

It takes like 3 minutes and I got time for that.

---

Result of `nixpkgs-review pr 199466` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vimPlugins.maktaba

  52 packages built:

- vimPlugins.SchemaStore-nvim
- vimPlugins.SpaceVim
- vimPlugins.SudoEdit-vim
- vimPlugins.YouCompleteMe
- vimPlugins.aerial-nvim
- vimPlugins.asyncrun-vim
- vimPlugins.bufdelete-nvim
- vimPlugins.catppuccin-nvim
- vimPlugins.chad
- vimPlugins.coc-nvim
- vimPlugins.completion-treesitter
- vimPlugins.coq-artifacts
- vimPlugins.coq-thirdparty
- vimPlugins.coq_nvim
- vimPlugins.dracula-nvim
- vimPlugins.editorconfig-vim
- vimPlugins.flake8-vim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lazy-lsp-nvim
- vimPlugins.lazygit-nvim
- vimPlugins.leap-ast-nvim
- vimPlugins.lf-vim
- vimPlugins.mini-nvim
- vimPlugins.neodev-nvim
- vimPlugins.neogit
- vimPlugins.neotest
- vimPlugins.neotest-haskell
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-base16
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-lint
- vimPlugins.nvim-navic
- vimPlugins.nvim-treesitter
- vimPlugins.onedarkpro-nvim
- vimPlugins.orgmode
- vimPlugins.python-mode
- vimPlugins.pywal-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.registers-nvim
- vimPlugins.rest-nvim
- vimPlugins.srcery-vim
- vimPlugins.tabby-nvim
- vimPlugins.tabnine-vim
- vimPlugins.telescope-manix
- vimPlugins.toggleterm-nvim
- vimPlugins.vim-airline-themes
- vimPlugins.vim-bazel
- vimPlugins.vim-codefmt
- vimPlugins.vim-floaterm
- vimPlugins.vim-illuminate
- vimPlugins.vim-maktaba
- vimPlugins.vimtex

---

So, the hashes are now verified by two people. If they are broken by tomorrow again this is definitely a bug in the fetcher and not the fault of a person.

Going to merge this when ofborg is done.
