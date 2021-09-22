From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.nltk: 3.6.2 -> 3.6.3
Date: Wed, 22 Sep 2021 23:48:48 +0000
Message-ID: <139034.c925408069@nixpkgs.nixlore.dev>
In-Reply-To: <139034@nixpkgs.nixlore.dev>
References: <139034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139034#issuecomment-925408069
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139034` at 4ad87fd6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit
- python39Packages.scancode-toolkit

  2 packages built successfully:

- python38Packages.nltk
- python39Packages.nltk

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/nltk/default.nix:34:0:
```
   |
34 |     description = "Natural Language Processing ToolKit";
   | ^
```
- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/nltk/default.nix:1:39:
```
  |
1 | { fetchPypi, buildPythonPackage, lib, six, singledispatch ? null, isPy3k
  |                                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139034` at 4ad87fd6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit
- python39Packages.scancode-toolkit

  2 packages built successfully:

- python38Packages.nltk
- python39Packages.nltk

  2 suggestions:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/nltk/default.nix:1:39:
```
  |
1 | { fetchPypi, buildPythonPackage, lib, six, singledispatch ? null, isPy3k
  |                                       ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/nltk/default.nix:34:0:
```
   |
34 |     description = "Natural Language Processing ToolKit";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
