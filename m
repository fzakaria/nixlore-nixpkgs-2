From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-slugify: 4.0.1 -> 5.0.2
Date: Wed, 09 Jun 2021 05:55:58 +0000
Message-ID: <126255.c857401281@nixpkgs.nixlore.dev>
In-Reply-To: <126255@nixpkgs.nixlore.dev>
References: <126255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126255#issuecomment-857401281
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126255` at 255e90f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.spacy-transformers

  1 package failed to build:

- home-assistant

  28 packages built successfully:

- aws-sam-cli
- cookiecutter (python38Packages.cookiecutter)
- csvkit
- kaggle (python38Packages.kaggle)
- kcc
- papis (python38Packages.papis)
- python38Packages.agate
- python38Packages.agate-dbf
- python38Packages.agate-excel
- python38Packages.agate-sql
- python38Packages.mesa
- python38Packages.pyruckus
- python38Packages.python-slugify
- python38Packages.sphinx-material
- python38Packages.transformers
- python39Packages.agate
- python39Packages.agate-dbf
- python39Packages.agate-excel
- python39Packages.agate-sql
- python39Packages.cookiecutter
- python39Packages.kaggle
- python39Packages.mesa
- python39Packages.papis
- python39Packages.pyruckus
- python39Packages.python-slugify
- python39Packages.sphinx-material
- python39Packages.transformers
- transifex-client

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/python-slugify/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126255` at 255e90f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  3 packages skipped due to time constraints:

- python38Packages.spacy-transformers
- python38Packages.transformers
- python39Packages.transformers

  26 packages built successfully:

- aws-sam-cli
- cookiecutter (python38Packages.cookiecutter)
- csvkit
- kaggle (python38Packages.kaggle)
- kcc
- papis (python38Packages.papis)
- python38Packages.agate
- python38Packages.agate-dbf
- python38Packages.agate-excel
- python38Packages.agate-sql
- python38Packages.mesa
- python38Packages.pyruckus
- python38Packages.python-slugify
- python38Packages.sphinx-material
- python39Packages.agate
- python39Packages.agate-dbf
- python39Packages.agate-excel
- python39Packages.agate-sql
- python39Packages.cookiecutter
- python39Packages.kaggle
- python39Packages.mesa
- python39Packages.papis
- python39Packages.pyruckus
- python39Packages.python-slugify
- python39Packages.sphinx-material
- transifex-client

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/python-slugify/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
