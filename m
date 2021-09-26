From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tweepy: 3.10.0 -> 4.0.0
Date: Sun, 26 Sep 2021 06:48:32 +0000
Message-ID: <139504.c927245141@nixpkgs.nixlore.dev>
In-Reply-To: <139504@nixpkgs.nixlore.dev>
References: <139504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139504#issuecomment-927245141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139504` at 0dd4e451 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- turses <https://gist.github.com/a23e3aef8d84f39f6f820dad7976b18f>

  5 packages built successfully:

- python38Packages.pyalgotrade
- python38Packages.tweepy
- python39Packages.pyalgotrade
- python39Packages.tweepy
- semiphemeral

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tweepy/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tweepy/default.nix:17:0:
```
   |
17 |     description = "Twitter library for python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139504` at 0dd4e451 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- turses <https://gist.github.com/0c7eb7167266d4dfa047d66521adf4c1>

  5 packages built successfully:

- python38Packages.pyalgotrade
- python38Packages.tweepy
- python39Packages.pyalgotrade
- python39Packages.tweepy
- semiphemeral

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tweepy/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tweepy/default.nix:17:0:
```
   |
17 |     description = "Twitter library for python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
