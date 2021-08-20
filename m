From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.rq: 1.8.1 -> 1.9.0
Date: Fri, 20 Aug 2021 07:52:32 +0000
Message-ID: <134833.c902506320@nixpkgs.nixlore.dev>
In-Reply-To: <134833@nixpkgs.nixlore.dev>
References: <134833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134833#issuecomment-902506320
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134833` at b2bf78e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.rq
- python39Packages.rq

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/rq/default.nix:21:0:
```
   |
21 |     description = "A simple, lightweight library for creating background jobs, and processing them";
   | ^
```
--------

Result of `nixpkgs-review pr 134833` at b2bf78e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.rq
- python39Packages.rq

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/rq/default.nix:21:0:
```
   |
21 |     description = "A simple, lightweight library for creating background jobs, and processing them";
   | ^
```
