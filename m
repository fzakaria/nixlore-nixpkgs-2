From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-storage-blob: 12.8.1 -> 12.9.0
Date: Wed, 22 Sep 2021 01:54:39 +0000
Message-ID: <138862.c924518115@nixpkgs.nixlore.dev>
In-Reply-To: <138862@nixpkgs.nixlore.dev>
References: <138862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138862#issuecomment-924518115
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138862` at 2a064c4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  16 packages built successfully:

- appdaemon
- azure-cli
- dvc-with-remotes
- python38Packages.azure-storage-blob
- python38Packages.gensim
- python38Packages.pathy
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.azure-storage-blob
- python39Packages.gensim
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- snakemake

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:0:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
--------

Result of `nixpkgs-review pr 138862` at 2a064c4f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.spacy <https://gist.github.com/4b58a72080e9ad15e0745edf71fdf82b>
- python38Packages.spacy-transformers <https://gist.github.com/d2ead5e86ae59839329f5c8ef451ee00>
- python38Packages.textacy <https://gist.github.com/e64a8796e258f169d69f75a8d212df00>
- python39Packages.spacy <https://gist.github.com/d98e36a45b0ebe1581f4d405abdfa190>
- python39Packages.spacy-transformers <https://gist.github.com/74e015871f0c1588c92ab68c95ee9785>
- python39Packages.textacy <https://gist.github.com/9cea0788b251c2f88f6ddf20db8491dc>

  16 packages built successfully:

- appdaemon
- azure-cli
- dvc-with-remotes
- python38Packages.azure-storage-blob
- python38Packages.gensim
- python38Packages.pathy
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.azure-storage-blob
- python39Packages.gensim
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- snakemake

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:0:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
