From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 0.9.21 -> 0.9.22
Date: Sat, 27 Mar 2021 16:34:29 +0000
Message-ID: <117801.c808758863@nixpkgs.nixlore.dev>
In-Reply-To: <117801@nixpkgs.nixlore.dev>
References: <117801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117801#issuecomment-808758863
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117801` at f4be46f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lightburn

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/lightburn/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `patchelf`.
Near pkgs/applications/graphics/lightburn/default.nix:1:16:
```
  |
1 | { lib, stdenv, patchelf, fetchurl, p7zip
  |                ^
```
