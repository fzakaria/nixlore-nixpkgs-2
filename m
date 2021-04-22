From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vim plugins wstrip.vim and vim strip trailing whitespace
Date: Thu, 22 Apr 2021 22:10:52 +0000
Message-ID: <120271.c825216466@nixpkgs.nixlore.dev>
In-Reply-To: <120271@nixpkgs.nixlore.dev>
References: <120271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120271#issuecomment-825216466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120271` at 4707d4a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages built successfully:

- spacevim
- vimPlugins.chadtree
- vimPlugins.compe-tabnine
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.lf-vim
- vimPlugins.lualine-nvim
- vimPlugins.neogit
- vimPlugins.nlua-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.plenary-nvim
- vimPlugins.sideways-vim
- vimPlugins.syntastic
- vimPlugins.telescope-nvim
- vimPlugins.unicode-vim
- vimPlugins.vim-choosewin
- vimPlugins.vim-dadbod
- vimPlugins.vim-floaterm
- vimPlugins.vim-gitgutter
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-quickrun
- vimPlugins.vim-signify
- vimPlugins.vim-startify
- vimPlugins.vim-strip-trailing-whitespace
- vimPlugins.vim-which-key
- vimPlugins.vimspector
- vimPlugins.wstrip-vim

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
