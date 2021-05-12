From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: use ffmpeg4
Date: Wed, 12 May 2021 19:14:19 +0000
Message-ID: <122751.c840032959@nixpkgs.nixlore.dev>
In-Reply-To: <122751@nixpkgs.nixlore.dev>
References: <122751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122751#issuecomment-840032959
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122751` at b051d3c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clipgrab

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/clipgrab/default.nix:45:3:
```
   |
45 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/clipgrab/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/clipgrab/default.nix:27:3:
```
   |
27 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 122751` at b051d3c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clipgrab
