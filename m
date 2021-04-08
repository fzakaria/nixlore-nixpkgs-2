From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxitreader: init at 2.4.4.0911
Date: Thu, 08 Apr 2021 00:00:24 +0000
Message-ID: <118769.c815346632@nixpkgs.nixlore.dev>
In-Reply-To: <118769@nixpkgs.nixlore.dev>
References: <118769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118769#issuecomment-815346632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118769` at 79e240f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- foxitreader

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/foxitreader/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/foxitreader/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `patchelf`.
Near pkgs/applications/misc/foxitreader/default.nix:1:44:
```
  |
1 | { mkDerivation, lib, fetchzip, libarchive, patchelf, autoPatchelfHook, libsecret, libGL, zlib, openssl, qtbase, qtwebkit, qtxmlpatterns }:
  |                                            ^
```
