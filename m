From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 17:01:40 +0000
Message-ID: <115424.c792902945@nixpkgs.nixlore.dev>
In-Reply-To: <115424@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#issuecomment-792902945
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115424` at d3af3319 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- cminpack <https://gist.github.com/ede39fd8e555469452da5317250c1d10>
- duktape <https://gist.github.com/5556ad0b6864307ee7aa70c15a5f675e>
- edbrowse <https://gist.github.com/25a5345c4f719e322a640aefc462e884>
- gerbera <https://gist.github.com/c6c402109ac5dd6c28b4a1e07b9c0d29>
- jikespg <https://gist.github.com/47104a5ca06b2561564156c2c7fa0806>
- openrct2 <https://gist.github.com/75fcb4003f492d9235a4dd6a0fcc0327>
- ripmime <https://gist.github.com/b812bea96d04fa88fb7040e28ea657ee>
- rman <https://gist.github.com/435d59624f1a5ca68c084b0a9e2a9395>

  6 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/tools/networking/ripmime/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/cminpack/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/rman/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/duktape/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/duktape/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/parsing/jikespg/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115424` at d3af3319 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- cminpack <https://gist.github.com/929b60b306aa6ec0f4f5bbf880363d19>
- duktape <https://gist.github.com/96c079c748db00467a219682e462da33>
- edbrowse <https://gist.github.com/dfc23287867c6eaf0bb25fb5d12d87c1>
- ethash <https://gist.github.com/9583096ddfb23a00d41844fd25f2bb08>
- gerbera <https://gist.github.com/e3c631eba139ca54e48dd06b2c991522>
- jikespg <https://gist.github.com/a53494d12e2fc888cc5d9a17b9e4d5e4>
- openrct2 <https://gist.github.com/eda4298b0508df0b440951b32387bebe>
- ripmime <https://gist.github.com/f51d3e8343c52903ed1b1c4635f887a0>
- rman <https://gist.github.com/81df7a0cdbd2ace2906c1d1dee50bc9f>

  6 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/tools/networking/ripmime/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/cminpack/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/rman/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/duktape/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/duktape/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/parsing/jikespg/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
