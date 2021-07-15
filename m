From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: 4.5.1 -> 4.6.0
Date: Thu, 15 Jul 2021 03:20:40 +0000
Message-ID: <130233.c880361267@nixpkgs.nixlore.dev>
In-Reply-To: <130233@nixpkgs.nixlore.dev>
References: <130233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130233#issuecomment-880361267
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130233` at f969bf1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pwntools <https://gist.github.com/bcce40c7f313c798bced568cf6714701> (python38Packages.pwntools)
- python39Packages.pwntools <https://gist.github.com/e26f928249644bf1d84a018e68d7858a>

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:87:0:
```
   |
87 |     description = "CTF framework and exploit development library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130233` at f969bf1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pwntools (python38Packages.pwntools)
- python39Packages.pwntools

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:87:0:
```
   |
87 |     description = "CTF framework and exploit development library";
   | ^
```
