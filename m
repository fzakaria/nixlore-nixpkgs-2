From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Wed, 24 Feb 2021 00:38:58 +0000
Message-ID: <114190.c784639704@nixpkgs.nixlore.dev>
In-Reply-To: <114190@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#issuecomment-784639704
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114190` at 29cca5c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ags <https://gist.github.com/da3e3ac2f5bf48626249f6158a435c5d>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/ags/default.nix:87:3:
```
   |
87 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/ags/default.nix:85:3:
```
   |
85 |   installPhase = "install -Dm755 ags -t $out/bin";
   |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/games/ags/default.nix:81:3:
```
   |
81 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 114190` at 29cca5c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ags <https://gist.github.com/5d0b6a29fcd85d06e63e05c859852068>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/ags/default.nix:87:3:
```
   |
87 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/ags/default.nix:85:3:
```
   |
85 |   installPhase = "install -Dm755 ags -t $out/bin";
   |   ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/games/ags/default.nix:81:3:
```
   |
81 |   enableParallelBuilding = true;
   |   ^
```
