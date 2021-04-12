From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vim plugins
Date: Mon, 12 Apr 2021 16:57:56 +0000
Message-ID: <119235.c817971369@nixpkgs.nixlore.dev>
In-Reply-To: <119235@nixpkgs.nixlore.dev>
References: <119235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119235#issuecomment-817971369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119235` at ee74b8ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- spacevim
- vimPlugins.LeaderF
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.coc-explorer
- vimPlugins.compe-tabnine
- vimPlugins.deol-nvim
- vimPlugins.git-blame-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.lf-vim
- vimPlugins.lualine-nvim
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.suda-vim
- vimPlugins.vim-android
- vimPlugins.vim-floaterm
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-rooter
- vimPlugins.vim-snippets
- vimPlugins.vim-terraform-completion
- vimPlugins.vimspector
- vimPlugins.wildfire-vim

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
