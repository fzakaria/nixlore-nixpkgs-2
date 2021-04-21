From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add vim plugin: ThePrimeagen/git-worktree.nvim
Date: Wed, 21 Apr 2021 15:26:13 +0000
Message-ID: <120073.c824151718@nixpkgs.nixlore.dev>
In-Reply-To: <120073@nixpkgs.nixlore.dev>
References: <120073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120073#issuecomment-824151718
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120073` at ebed7846 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe

--------

Result of `nixpkgs-review pr 120073` at ebed7846 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.barbar-nvim
- vimPlugins.chadtree
- vimPlugins.compe-tabnine
- vimPlugins.defx-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.plenary-nvim
- vimPlugins.telescope-nvim
- vimPlugins.vim-elixir
- vimPlugins.vim-matchup
- vimPlugins.vim-vsnip
- vimPlugins.vimspector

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
