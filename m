From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: init vim-haskell-module-name, lush-nvim, telescope-z-nvim, telescope-symbols-nvim
Date: Tue, 13 Apr 2021 03:39:11 +0000
Message-ID: <119273.c818407444@nixpkgs.nixlore.dev>
In-Reply-To: <119273@nixpkgs.nixlore.dev>
References: <119273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119273#issuecomment-818407444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119273` at e696669d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages built successfully:

- spacevim
- vimPlugins.ale
- vimPlugins.chadtree
- vimPlugins.coc-explorer
- vimPlugins.compe-tabnine
- vimPlugins.deol-nvim
- vimPlugins.git-blame-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.julia-vim
- vimPlugins.lf-vim
- vimPlugins.lualine-nvim
- vimPlugins.lush-nvim
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.registers-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-android
- vimPlugins.vim-floaterm
- vimPlugins.vim-fugitive
- vimPlugins.vim-haskell-module-name
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-rhubarb
- vimPlugins.vim-rooter
- vimPlugins.vim-snippets
- vimPlugins.vim-terraform-completion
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
