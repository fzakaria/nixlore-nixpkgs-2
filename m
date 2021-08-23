From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.0.00 -> 1.0.01
Date: Mon, 23 Aug 2021 21:04:29 +0000
Message-ID: <135192.c904130264@nixpkgs.nixlore.dev>
In-Reply-To: <135192@nixpkgs.nixlore.dev>
References: <135192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135192#issuecomment-904130264
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135192` at 603adbcf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
