From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.hg-evolve: 10.3.1 -> 10.3.2
Date: Mon, 31 May 2021 17:08:34 +0000
Message-ID: <125106.c851601985@nixpkgs.nixlore.dev>
In-Reply-To: <125106@nixpkgs.nixlore.dev>
References: <125106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125106#issuecomment-851601985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125106` at f15e368a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hg-evolve
- python39Packages.hg-evolve

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/hg-evolve/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/hg-evolve/default.nix:19:0:
```
   |
19 |     description = "Enables the “changeset evolution” feature of Mercurial core";
   | ^
```
--------

Result of `nixpkgs-review pr 125106` at f15e368a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hg-evolve
- python39Packages.hg-evolve

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/hg-evolve/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/hg-evolve/default.nix:19:0:
```
   |
19 |     description = "Enables the “changeset evolution” feature of Mercurial core";
   | ^
```
