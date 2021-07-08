From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.requests-cache: 0.6.4 -> 0.7.0
Date: Thu, 08 Jul 2021 16:56:59 +0000
Message-ID: <129635.c876596485@nixpkgs.nixlore.dev>
In-Reply-To: <129635@nixpkgs.nixlore.dev>
References: <129635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129635#issuecomment-876596485
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129635` at 8692bf92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/df6413cd77e33d154126337c528c1c1c>
- python39Packages.tvdb_api <https://gist.github.com/6e55b70652e836ad8c2732b64df7e517>

  6 packages built successfully:

- cryptop
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache
- tvnamer

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tvdb_api/default.nix:25:0:
```
   |
25 |     description = "Simple to use TVDB (thetvdb.com) API in Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129635` at 8692bf92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tvdb_api <https://gist.github.com/c220b0c45d4e7e9b428515718cbe623b>
- python39Packages.tvdb_api <https://gist.github.com/2a98d2e0d41c70649bb2fceb26fe52ac>

  6 packages built successfully:

- cryptop
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.pysychonaut
- python39Packages.requests-cache
- tvnamer

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tvdb_api/default.nix:25:0:
```
   |
25 |     description = "Simple to use TVDB (thetvdb.com) API in Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
