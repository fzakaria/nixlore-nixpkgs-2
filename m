From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipdate: 0.5.2 -> 0.5.5
Date: Sat, 31 Jul 2021 23:02:09 +0000
Message-ID: <132249.c890414201@nixpkgs.nixlore.dev>
In-Reply-To: <132249@nixpkgs.nixlore.dev>
References: <132249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132249#issuecomment-890414201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132249` at a895c83b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.perfplot <https://gist.github.com/e7777f09eefe511eba6ba9db44dd5ca9>
- python39Packages.perfplot <https://gist.github.com/ef0f9b858e04f601085bb37c102b5247>

  2 packages built successfully:

- python38Packages.pipdate
- python39Packages.pipdate

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pipdate/default.nix:39:0:
```
   |
39 |     description = "pip update helpers";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132249` at a895c83b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.perfplot <https://gist.github.com/4d0bc33bf67ada65410ae758bafd0d8a>
- python39Packages.perfplot <https://gist.github.com/16e31e2f783b614c470e88e2ea10ecab>

  2 packages built successfully:

- python38Packages.pipdate
- python39Packages.pipdate

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pipdate/default.nix:39:0:
```
   |
39 |     description = "pip update helpers";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
