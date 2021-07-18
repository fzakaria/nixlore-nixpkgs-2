From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caja-with-extensions: deprecate phases
Date: Sun, 18 Jul 2021 16:20:19 +0000
Message-ID: <130542.c882081584@nixpkgs.nixlore.dev>
In-Reply-To: <130542@nixpkgs.nixlore.dev>
References: <130542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130542#issuecomment-882081584
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130542` at 539dbfae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mate.caja-with-extensions

  4 suggestions:

- warning: unused-argument

Unused argument: `mateUpdateScript`.
Near pkgs/desktops/mate/caja-with-extensions/default.nix:1:86:
```
  |
1 | { stdenv, lib, makeWrapper, caja-extensions, caja, extensions ? [ caja-extensions ], mateUpdateScript }:
  |                                                                                      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/mate/caja-with-extensions/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/mate/caja-with-extensions/default.nix:11:10:
```
   |
11 |   inherit caja;
   |          ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/desktops/mate/caja-with-extensions/default.nix:11:10:
```
   |
11 |   inherit caja;
   |          ^
```
