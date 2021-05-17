From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Mon, 17 May 2021 00:42:22 +0000
Message-ID: <123305.c841907708@nixpkgs.nixlore.dev>
In-Reply-To: <123305@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#issuecomment-841907708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123305` at 32bc98b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mfcj430w-cupswrapper
- mfcj430wlpr

  7 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`mv ' doesn't match anything in file 'cupswrapper/cupswrappermfcj430w'
Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:85:0:
```
   |
85 |     description = "Brother MFC-J430W CUPS wrapper driver";
   | ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:30:79:
```
   |
30 | { lib, stdenv, fetchurl, makeWrapper, cups, perl, coreutils, gnused, gnugrep, pkgs, mfcj430wlpr }:
   |                                                                               ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:44:3:
```
   |
44 |   patchPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`cp ' doesn't match anything in file 'cupswrapper/cupswrappermfcj430w'
Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:85:0:
```
   |
85 |     description = "Brother MFC-J430W CUPS wrapper driver";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:63:3:
```
   |
63 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:57:3:
```
   |
57 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix:86:5:
```
   |
86 |     license = lib.licenses.gpl2;
   |     ^
```
