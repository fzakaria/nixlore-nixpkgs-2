From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim: add nvim-base16, lsp-colors-nvim
Date: Fri, 23 Apr 2021 22:33:14 +0000
Message-ID: <120458.c825975981@nixpkgs.nixlore.dev>
In-Reply-To: <120458@nixpkgs.nixlore.dev>
References: <120458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120458#issuecomment-825975981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120458` at 88289c4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built successfully:

- spacevim
- vimPlugins.chadtree
- vimPlugins.coc-nvim
- vimPlugins.compe-tabnine
- vimPlugins.dracula-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.julia-vim
- vimPlugins.lsp-colors-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neogit
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-dap
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.rust-tools-nvim
- vimPlugins.telescope-nvim
- vimPlugins.vim-airline
- vimPlugins.vim-fugitive
- vimPlugins.vim-go
- vimPlugins.vim-startify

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

Result of `nixpkgs-review pr 120458` at 88289c4b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
