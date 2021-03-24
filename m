From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prance: unbreak
Date: Wed, 24 Mar 2021 15:48:10 +0000
Message-ID: <117481.c805938839@nixpkgs.nixlore.dev>
In-Reply-To: <117481@nixpkgs.nixlore.dev>
References: <117481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117481#issuecomment-805938839
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117481` at af483518 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/e675a573b3736ef740a42f83e3bab4b9>

  6 packages built successfully:

- python38Packages.apispec
- python38Packages.flask-appbuilder
- python38Packages.prance
- python39Packages.apispec
- python39Packages.flask-appbuilder
- python39Packages.prance

  1 suggestion:

- warning: unused-argument

Unused argument: `sphinx`.
Near pkgs/development/python-modules/prance/default.nix:12:3:
```
   |
12 | , sphinx
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117481` at af483518 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/a54352257563af647e95aeec280bf6b5>

  6 packages built successfully:

- python38Packages.apispec
- python38Packages.flask-appbuilder
- python38Packages.prance
- python39Packages.apispec
- python39Packages.flask-appbuilder
- python39Packages.prance

  1 suggestion:

- warning: unused-argument

Unused argument: `sphinx`.
Near pkgs/development/python-modules/prance/default.nix:12:3:
```
   |
12 | , sphinx
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
