From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-heatmap: 8 -> 9; python.pkgs.btrfs: 11 -> 12
Date: Sat, 17 Apr 2021 21:47:13 +0000
Message-ID: <119753.c821892151@nixpkgs.nixlore.dev>
In-Reply-To: <119753@nixpkgs.nixlore.dev>
References: <119753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119753#issuecomment-821892151
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119753` at 096b69e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- btrfs-heatmap
- python38Packages.btrfs
- python39Packages.btrfs

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/filesystems/btrfs-heatmap/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/btrfs/default.nix:18:0:
```
   |
18 |     description = "Inspect btrfs filesystems";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/filesystems/btrfs-heatmap/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 119753` at 2c8cbbb0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- btrfs-heatmap
- python38Packages.btrfs
- python39Packages.btrfs
