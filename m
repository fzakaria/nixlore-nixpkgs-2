From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.trimesh: 3.9.20 -> 3.9.28
Date: Sat, 21 Aug 2021 05:24:56 +0000
Message-ID: <134817.c903061613@nixpkgs.nixlore.dev>
In-Reply-To: <134817@nixpkgs.nixlore.dev>
References: <134817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134817#issuecomment-903061613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134817` at 1457ec79 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cura
- python38Packages.trimesh
- python39Packages.trimesh

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/trimesh/default.nix:19:0:
```
   |
19 |     description = "Python library for loading and using triangular meshes.";
   | ^
```
--------

Result of `nixpkgs-review pr 134817` at 1457ec79 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cura
- python38Packages.trimesh
- python39Packages.trimesh

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/trimesh/default.nix:19:0:
```
   |
19 |     description = "Python library for loading and using triangular meshes.";
   | ^
```
