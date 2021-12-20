From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.mini-nvim: init at 2021-12-19 (for the third time)
Date: Mon, 20 Dec 2021 19:56:59 +0000
Message-ID: <151437.c998226254@nixpkgs.nixlore.dev>
In-Reply-To: <151437@nixpkgs.nixlore.dev>
References: <151437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151437#issuecomment-998226254
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 151437` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-colorschemes

  50 packages built:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.LeaderF
- vimPlugins.SchemaStore-nvim
- vimPlugins.chadtree
- vimPlugins.cmp-buffer
- vimPlugins.cmp-path
- vimPlugins.coc-nvim
- vimPlugins.comment-nvim
- vimPlugins.completion-treesitter
- vimPlugins.crates-nvim
- vimPlugins.falcon
- vimPlugins.goto-preview
- vimPlugins.jsonc-vim
- vimPlugins.lean-nvim
- vimPlugins.lightspeed-nvim
- vimPlugins.lispdocs-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.luasnip
- vimPlugins.mini-nvim
- vimPlugins.minimap-vim
- vimPlugins.neorg
- vimPlugins.nui-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-code-action-menu
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-neoclip-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.refactoring-nvim
- vimPlugins.registers-nvim
- vimPlugins.stabilize-nvim
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-css-color
- vimPlugins.vim-flog
- vimPlugins.vim-rails
- vimPlugins.vim-salve
- vimPlugins.vim-sleuth
- vimPlugins.vim-slime
- vimPlugins.vim-startuptime
- vimPlugins.vim-test
- vimPlugins.vimtex
```
error: hash mismatch in fixed-output derivation '/nix/store/03k8iyms9hadvk2a8csalqhnlr3s7nb3-source.drv':
specified: sha256-5Y29LUC1cddrX/mwLQoMTWxRcvXHYrgRo+s5IKRx+k4=
got:          sha256-JhBnyvuKqP0ddKTUi+oVrfBd4Af/pxW4Goe+DfjB6LE=
```
