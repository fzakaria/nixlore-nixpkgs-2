From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.8.11 -> 1.9.5
Date: Wed, 28 Jul 2021 16:20:15 +0000
Message-ID: <131726.c888443145@nixpkgs.nixlore.dev>
In-Reply-To: <131726@nixpkgs.nixlore.dev>
References: <131726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131726#issuecomment-888443145
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131726` at e97a7203 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- freeplane

  3 suggestions:

- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/applications/misc/freeplane/default.nix:1:69:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, makeWrapper, writeText, runtimeShell, jdk11, perl, gradle_5, which }:
  |                                                                     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/freeplane/default.nix:91:3:
```
   |
91 |   buildPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/freeplane/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, makeWrapper, writeText, runtimeShell, jdk11, perl, gradle_5, which }:
  |                ^
```
