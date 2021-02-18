From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.farbfeld: init at 2019-08-12
Date: Thu, 18 Feb 2021 19:38:44 +0000
Message-ID: <113585.c781587559@nixpkgs.nixlore.dev>
In-Reply-To: <113585@nixpkgs.nixlore.dev>
References: <113585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113585#issuecomment-781587559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113585` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- gimp-with-plugins
- gimpPlugins.farbfeld
- glimpse-with-plugins
- glimpsePlugins.farbfeld

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gimpPlugins.farbfeld:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:99:5:
```
   |
99 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:95:5:
```
   |
95 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `config`.
Near pkgs/applications/graphics/gimp/plugins/default.nix:5:3:
```
  |
5 | { config, lib, pkgs }:
  |   ^
```
gimp-with-plugins:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
glimpsePlugins.farbfeld:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:99:5:
```
   |
99 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:95:5:
```
   |
95 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `config`.
Near pkgs/applications/graphics/gimp/plugins/default.nix:5:3:
```
  |
5 | { config, lib, pkgs }:
  |   ^
```
glimpse-with-plugins:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
