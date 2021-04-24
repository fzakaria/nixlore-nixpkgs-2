From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add VLS (new Vue language server) as a new node package
Date: Sat, 24 Apr 2021 08:31:23 +0000
Message-ID: <120498.c826057826@nixpkgs.nixlore.dev>
In-Reply-To: <120498@nixpkgs.nixlore.dev>
References: <120498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120498#issuecomment-826057826
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120498` at c0577e32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- iosevka
- lumo

  2 packages built successfully:

- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb

--------

Result of `nixpkgs-review pr 120498` at c0577e32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/9222a17e595b1bcd613475b46f64e48a>

  4 packages skipped due to time constraints:

- iosevka
- lumo
- sage
- sageWithDoc

  25 packages built successfully:

- balanceofsatoshis
- emojione
- epgstation
- flood
- fx
- gtop
- image_optim
- joplin
- mirakurun
- n8n
- postcss-cli
- redoc-cli
- teck-programmer
- thelounge
- vimPlugins.coc-diagnostic
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- wasm-text-gen

  22 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:85191:5:
```
      |
85191 |     meta = {
      |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/node-packages/node-env.nix:416:7:
```
    |
416 |       installPhase = ''
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:82945:5:
```
      |
82945 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:95736:5:
```
      |
95736 |     meta = {
      |     ^
```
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

Near pkgs/development/node-packages/node-env.nix:409:14:
```
    |
409 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

nodePackages.node-gyp-build is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:93502:5:
```
      |
93502 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:103719:5:
```
       |
103719 |     meta = {
       |     ^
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88220:5:
```
      |
88220 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:67965:5:
```
      |
67965 |     meta = {
      |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:111780:5:
```
       |
111780 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100682:5:
```
       |
100682 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:66823:5:
```
      |
66823 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:82525:5:
```
      |
82525 |     meta = {
      |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:110215:5:
```
       |
110215 |     meta = {
       |     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/node-packages/node-packages.nix:3:54:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                                                      ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

nodePackages.node-pre-gyp is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
