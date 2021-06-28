From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-06-21 -> 2021-06-28
Date: Mon, 28 Jun 2021 21:58:54 +0000
Message-ID: <128512.c870072511@nixpkgs.nixlore.dev>
In-Reply-To: <128512@nixpkgs.nixlore.dev>
References: <128512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128512#issuecomment-870072511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128512` at e23ea1c5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- iosevka
- lumo
- timedoctor

  34 packages built successfully:

- antora
- balanceofsatoshis
- bat-extras.prettybat
- castnow
- create-cycle-app
- discourse
- emojione
- epgstation
- gtop
- image_optim
- joplin
- mastodon-bot
- mirakurun
- netlify-cli
- nixos-install-tools
- parity-ui
- postcss-cli
- pyright
- redoc-cli
- rust-analyzer
- rust-analyzer-unwrapped
- slack
- teleprompter
- thelounge
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- yaml-language-server
- zerobin

  5 suggestions:

- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/node-packages/node-packages.nix:3:46:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
--------

Result of `nixpkgs-review pr 128512` at e23ea1c5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- iosevka
- lumo

  10 packages built successfully:

- bat-extras.prettybat
- discourse
- nixos-install-tools
- parity-ui
- rust-analyzer
- rust-analyzer-unwrapped
- teleprompter
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- zerobin
