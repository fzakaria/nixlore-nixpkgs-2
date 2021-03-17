From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Wed, 17 Mar 2021 03:34:40 +0000
Message-ID: <116576.c800767721@nixpkgs.nixlore.dev>
In-Reply-To: <116576@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#issuecomment-800767721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116576` at 2d2896ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- juniper <https://gist.github.com/9069422081919c73414b337cbd6eef5e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/juniper/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `writeTextFile`.
Near pkgs/development/compilers/juniper/default.nix:1:16:
```
  |
1 | { lib, stdenv, writeTextFile, fetchzip, mono }:
  |                ^
```
--------

Result of `nixpkgs-review pr 116576` at 2d2896ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- juniper <https://gist.github.com/cfe274a1790ac1fe9cba4831f745fcb7>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/juniper/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `writeTextFile`.
Near pkgs/development/compilers/juniper/default.nix:1:16:
```
  |
1 | { lib, stdenv, writeTextFile, fetchzip, mono }:
  |                ^
```
