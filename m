From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] python3Packages.flask-appbuilder: 3.3.0 -> 3.3.2
Date: Sun, 12 Sep 2021 03:35:26 +0000
Message-ID: <137428.c917543822@nixpkgs.nixlore.dev>
In-Reply-To: <137428@nixpkgs.nixlore.dev>
References: <137428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137428#issuecomment-917543822
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137428` at 8125cc6f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/96cc7ace2aa80b02e8d68ce6a5cafa71>

  2 packages built successfully:

- python38Packages.flask-appbuilder
- python39Packages.flask-appbuilder

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'click>=6.7, <8' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/flask-appbuilder/default.nix:84:0:
```
   |
84 |     description = "Simple and rapid application development framework, built on top of Flask";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137428` at 8125cc6f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/e638448f420fbbf6556c5eeb6f40aa1d>

  2 packages built successfully:

- python38Packages.flask-appbuilder
- python39Packages.flask-appbuilder

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'click>=6.7, <8' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/flask-appbuilder/default.nix:84:0:
```
   |
84 |     description = "Simple and rapid application development framework, built on top of Flask";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
