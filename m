From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: unbreak
Date: Sun, 09 May 2021 12:36:38 +0000
Message-ID: <122330.c835798950@nixpkgs.nixlore.dev>
In-Reply-To: <122330@nixpkgs.nixlore.dev>
References: <122330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122330#issuecomment-835798950
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122330` at 725cdef3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/69b4547cf7e592bc09b1cd9574d70637>

  4 packages built successfully:

- python38Packages.flask-appbuilder
- python38Packages.prison
- python39Packages.flask-appbuilder
- python39Packages.prison

  3 suggestions:

- warning: unused-argument

Unused argument: `nose`.
Near pkgs/development/python-modules/flask-appbuilder/default.nix:4:3:
```
  |
4 | , nose
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/flask-appbuilder/default.nix:37:15:
```
   |
37 |   patches = [ ./flask-jwt-extended-4.1-compat.patch ];
   |               ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/flask-appbuilder/default.nix:74:0:
```
   |
74 |     description = "Simple and rapid application development framework, built on top of Flask";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122330` at 725cdef3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/49a4cfc08aed0b00c32b02742c3a67ce>

  4 packages built successfully:

- python38Packages.flask-appbuilder
- python38Packages.prison
- python39Packages.flask-appbuilder
- python39Packages.prison

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/flask-appbuilder/default.nix:74:0:
```
   |
74 |     description = "Simple and rapid application development framework, built on top of Flask";
   | ^
```
- warning: unused-argument

Unused argument: `nose`.
Near pkgs/development/python-modules/flask-appbuilder/default.nix:4:3:
```
  |
4 | , nose
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/flask-appbuilder/default.nix:37:15:
```
   |
37 |   patches = [ ./flask-jwt-extended-4.1-compat.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
