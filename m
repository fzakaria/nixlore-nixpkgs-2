From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.4.3 -> 1.5.0
Date: Wed, 24 Mar 2021 22:40:42 +0000
Message-ID: <117527.c806230757@nixpkgs.nixlore.dev>
In-Reply-To: <117527@nixpkgs.nixlore.dev>
References: <117527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117527#issuecomment-806230757
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117527` at ce68df16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tiled

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/editors/tiled/default.nix:18:3:
```
   |
18 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 117527` at ce68df16 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tiled

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/editors/tiled/default.nix:18:3:
```
   |
18 |   enableParallelBuilding = true;
   |   ^
```
