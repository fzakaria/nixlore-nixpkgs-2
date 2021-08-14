From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcompare: 4.3.7.25118 -> 4.4.0.25886
Date: Sat, 14 Aug 2021 08:35:29 +0000
Message-ID: <133863.c898865600@nixpkgs.nixlore.dev>
In-Reply-To: <133863@nixpkgs.nixlore.dev>
References: <133863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133863#issuecomment-898865600
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133863` at 08641426 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bcompare

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/bcompare/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/version-management/bcompare/default.nix:1:126:
```
  |
1 | { autoPatchelfHook, bzip2, cairo, coreutils, fetchurl, gdk-pixbuf, pango, gtk2, kcoreaddons, ki18n, kio, kservice, lib, qt4, qtbase, stdenv, runtimeShell }:
  |                                                                                                                              ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/applications/version-management/bcompare/default.nix:1:35:
```
  |
1 | { autoPatchelfHook, bzip2, cairo, coreutils, fetchurl, gdk-pixbuf, pango, gtk2, kcoreaddons, ki18n, kio, kservice, lib, qt4, qtbase, stdenv, runtimeShell }:
  |                                   ^
```
- warning: unused-argument

Unused argument: `qt4`.
Near pkgs/applications/version-management/bcompare/default.nix:1:121:
```
  |
1 | { autoPatchelfHook, bzip2, cairo, coreutils, fetchurl, gdk-pixbuf, pango, gtk2, kcoreaddons, ki18n, kio, kservice, lib, qt4, qtbase, stdenv, runtimeShell }:
  |                                                                                                                         ^
```
