From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minitube: 3.6 -> 3.8.1
Date: Sat, 06 Mar 2021 10:59:18 +0000
Message-ID: <115241.c791912244@nixpkgs.nixlore.dev>
In-Reply-To: <115241@nixpkgs.nixlore.dev>
References: <115241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115241#issuecomment-791912244
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115241` at b857d984 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minitube <https://gist.github.com/9988cb16be4972d82191d95cf4428e48>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/minitube/default.nix:36:5:
```
   |
36 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/minitube/default.nix:24:3:
```
   |
24 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 115241` at b857d984 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minitube <https://gist.github.com/71ab0b9ef92bd77bdfa280d540ab544d>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/minitube/default.nix:36:5:
```
   |
36 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/minitube/default.nix:24:3:
```
   |
24 |   enableParallelBuilding = true;
   |   ^
```
