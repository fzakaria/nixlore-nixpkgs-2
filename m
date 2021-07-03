From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ase: 3.21.1 -> 3.22.0
Date: Sat, 03 Jul 2021 02:09:51 +0000
Message-ID: <129047.c873328423@nixpkgs.nixlore.dev>
In-Reply-To: <129047@nixpkgs.nixlore.dev>
References: <129047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129047#issuecomment-873328423
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129047` at 638c0dfa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.dftfit <https://gist.github.com/80ef5015589a3f54d1338f65d6ebc8ab>
- python38Packages.lammps-cython <https://gist.github.com/bca301a570194fb308e1319d0e33dbc7>
- python39Packages.lammps-cython <https://gist.github.com/8f4a6989e18112b617f0b6eae6bf8a63>

  4 packages built successfully:

- python38Packages.ase
- python38Packages.boltztrap2
- python39Packages.ase
- python39Packages.boltztrap2

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ase/default.nix:33:0:
```
   |
33 |     description = "Atomic Simulation Environment";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
