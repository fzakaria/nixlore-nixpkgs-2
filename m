From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.Wand: 0.6.6 -> 0.6.7
Date: Thu, 19 Aug 2021 11:54:18 +0000
Message-ID: <134756.c901852064@nixpkgs.nixlore.dev>
In-Reply-To: <134756@nixpkgs.nixlore.dev>
References: <134756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134756#issuecomment-901852064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134756` at 593e3103 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.SQLAlchemy-ImageAttach <https://gist.github.com/459d054301838166104e5515f65eb90d>
- python39Packages.SQLAlchemy-ImageAttach <https://gist.github.com/7934aabfc12bff7ae07addb303ec55a1>

  3 packages built successfully:

- calibre-web
- python38Packages.Wand
- python39Packages.Wand

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/Wand/default.nix:28:0:
```
   |
28 |     description = "Ctypes-based simple MagickWand API binding for Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134756` at 593e3103 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.SQLAlchemy-ImageAttach <https://gist.github.com/e99fdf769a4e967dca963b32d2039c3e>
- python39Packages.SQLAlchemy-ImageAttach <https://gist.github.com/2869b7cdc0263c80a5a790d623e4c55b>

  3 packages built successfully:

- calibre-web
- python38Packages.Wand
- python39Packages.Wand

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/Wand/default.nix:28:0:
```
   |
28 |     description = "Ctypes-based simple MagickWand API binding for Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
