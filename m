From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Sat, 15 May 2021 06:27:00 +0000
Message-ID: <123065.c841609115@nixpkgs.nixlore.dev>
In-Reply-To: <123065@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#issuecomment-841609115
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123065` at c4e2c673 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python39Packages.batchspawner <https://gist.github.com/e709a6cdb6e520716e2317260a964533>
- python39Packages.dockerspawner <https://gist.github.com/f981c9e12cc69ccd18eaccccbef9e0e1>
- python39Packages.jupyterhub <https://gist.github.com/7d4712df3b89ed4d3fb594e0575f8c7f>
- python39Packages.jupyterhub-ldapauthenticator <https://gist.github.com/ae2a25b9fb7e3852b31840e0e7077209>
- python39Packages.jupyterhub-systemdspawner <https://gist.github.com/a298d42d9896ac02e9dd5085965cc7f7>
- python39Packages.jupyterhub-tmpauthenticator <https://gist.github.com/82af21b04dc8a53b7e075f50c4813d5c>
- python39Packages.oauthenticator <https://gist.github.com/dd0e97bc517a2172844beb1554408e92>

  2 packages skipped due to time constraints:

- iosevka
- lumo

  15 packages built successfully:

- bat-extras.prettybat
- discourse
- mx-puppet-discord
- parity-ui
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- teleprompter
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- zerobin

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123065` at c4e2c673 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- netlify-cli <https://gist.github.com/cce53cc5ffec4cc19aa76b1cdc5e5874>
- python38Packages.batchspawner <https://gist.github.com/1ea947ec69a0a9bc8009ba9f4dd5989d>
- python38Packages.dockerspawner <https://gist.github.com/8d779fbcc4f6976ca8633787ebac2da5>
- python38Packages.jupyterhub <https://gist.github.com/cc8503096184ec8f8bdd923e01c13de7>
- python38Packages.jupyterhub-ldapauthenticator <https://gist.github.com/365ce29e7429d23a33b69619382170af>
- python38Packages.jupyterhub-systemdspawner <https://gist.github.com/aa44f7f46b3d666b5cb82d79f72e6c40>
- python38Packages.jupyterhub-tmpauthenticator <https://gist.github.com/04880dec10749bbf1548679cb93b12b6>
- python38Packages.oauthenticator <https://gist.github.com/bba9f60f96a58897ae6c7e68a025f3d4>

  2 packages skipped due to time constraints:

- iosevka
- lumo

  55 packages built successfully:

- antora
- balanceofsatoshis
- bat-extras.prettybat
- bitwarden-cli
- castnow
- create-cycle-app
- discourse
- epgstation
- fast-cli
- flood
- gtop
- hueadm
- joplin
- mastodon-bot
- mirakurun
- mx-puppet-discord
- n8n
- parity-ui
- pm2
- postcss-cli
- pscid
- pulp
- pyright
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- slack
- teck-programmer
- teleprompter
- thelounge
- vimPlugins.coc-diagnostic
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-highlight
- vimPlugins.coc-lists
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-snippets
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-tslint
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- wasm-text-gen
- yaml-language-server
- zerobin

  57 suggestions:

- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/development/node-packages/node-packages.nix:3:31:
```
  |
3 | {nodeEnv, fetchurl, fetchgit, nix-gitignore, stdenv, lib, globalBuildInputs ? []}:
  |                               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100653:5:
```
       |
100653 |     meta = {
       |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/node-packages/node-env.nix:409:14:
```
    |
409 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:93455:5:
```
      |
93455 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:117340:5:
```
       |
117340 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100708:5:
```
       |
100708 |     meta = {
       |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

nodePackages.node-pre-gyp is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:101057:5:
```
       |
101057 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/default.nix:65:7:
```
   |
65 |       meta.mainProgram = "bw";
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:73660:5:
```
      |
73660 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:117302:5:
```
       |
117302 |     version = "0.19.0";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:80319:5:
```
      |
80319 |     version = "1.0.0";
      |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/node-packages/default.nix:65:7:
```
   |
65 |       meta.mainProgram = "bw";
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100487:5:
```
       |
100487 |     meta = {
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
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:111356:5:
```
       |
111356 |     version = "4.2.0";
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:82424:5:
```
      |
82424 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:100973:5:
```
       |
100973 |     meta = {
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:64820:5:
```
      |
64820 |     version = "1.16.0";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:64492:5:
```
      |
64492 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:64467:5:
```
      |
64467 |     version = "2.3.4";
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
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:82418:5:
```
      |
82418 |     version = "4.5.4";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:86284:5:
```
      |
86284 |     version = "1.2.0";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:93720:5:
```
      |
93720 |     version = "3.29.15";
      |     ^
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

Near pkgs/development/node-packages/node-packages.nix:67806:5:
```
      |
67806 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:101051:5:
```
       |
101051 |     version = "1.1.139";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:68791:5:
```
      |
68791 |     version = "0.6.0";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:103342:5:
```
       |
103342 |     version = "0.11.4";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:66660:5:
```
      |
66660 |     version = "1.11.0";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:73505:5:
```
      |
73505 |     version = "5.0.0";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:88169:5:
```
      |
88169 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:100545:5:
```
       |
100545 |     version = "8.3.1";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:67123:5:
```
      |
67123 |     version = "8.0.11";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:95705:5:
```
      |
95705 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:93195:5:
```
      |
93195 |     version = "3.5.0";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:110205:5:
```
       |
110205 |     meta = {
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:100683:5:
```
       |
100683 |     version = "2.9.3";
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:103694:5:
```
       |
103694 |     meta = {
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:100720:5:
```
       |
100720 |     version = "15.0.0";
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:111791:5:
```
       |
111791 |     meta = {
       |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:85132:5:
```
      |
85132 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:87440:5:
```
      |
87440 |     version = "1.8.1";
      |     ^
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

Near pkgs/development/node-packages/node-packages.nix:80492:5:
```
      |
80492 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:86328:5:
```
      |
86328 |     meta = {
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:66698:5:
```
      |
66698 |     meta = {
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:92689:5:
```
      |
92689 |     version = "1.10.12-20210326145549";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:110127:5:
```
       |
110127 |     version = "1.1.1";
       |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:100271:5:
```
       |
100271 |     version = "4.5.6";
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
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:400:7:
```
    |
400 |       name = "node_${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:85054:5:
```
      |
85054 |     version = "1.1.0";
      |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:92972:5:
```
      |
92972 |     meta = {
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-packages.nix:69202:5:
```
      |
69202 |     meta = {
      |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
