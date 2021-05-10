From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: add specs-vim and hologram-nvim
Date: Mon, 10 May 2021 15:04:20 +0000
Message-ID: <122456.c836811441@nixpkgs.nixlore.dev>
In-Reply-To: <122456@nixpkgs.nixlore.dev>
References: <122456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122456#issuecomment-836811441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122456` at 9bf3ecbe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- spacevim
- vimPlugins.coc-clap
- vimPlugins.coc-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.hologram-nvim
- vimPlugins.lazygit-nvim
- vimPlugins.nvim-bqf
- vimPlugins.rust-tools-nvim
- vimPlugins.specs-nvim
- vimPlugins.vim-grepper
- vimPlugins.wildfire-vim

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

Result of `nixpkgs-review pr 122456` at 9bf3ecbe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
