From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] StarUML: 2.8.1 -> 4.0.1
Date: Wed, 25 Aug 2021 10:00:52 +0000
Message-ID: <135599.c905358750@nixpkgs.nixlore.dev>
In-Reply-To: <135599@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599#issuecomment-905358750
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135599` at ca71c064 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- staruml

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/staruml/default.nix:56:3:
```
   |
56 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/staruml/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `patchelf`.
Near pkgs/tools/misc/staruml/default.nix:2:9:
```
  |
2 | , dpkg, patchelf
  |         ^
```
