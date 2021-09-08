From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-resumable-media: 2.0.1 -> 2.0.2
Date: Wed, 08 Sep 2021 08:38:55 +0000
Message-ID: <137074.c915036860@nixpkgs.nixlore.dev>
In-Reply-To: <137074@nixpkgs.nixlore.dev>
References: <137074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137074#issuecomment-915036860
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137074` at 377848dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  16 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-resumable-media
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-resumable-media
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-google-auth-2.0.1

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-google-auth-2.0.1

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
--------

Result of `nixpkgs-review pr 137074` at 377848dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.spacy <https://gist.github.com/0ea9ade828c4280ae7593ebf20d59c70>
- python38Packages.textacy <https://gist.github.com/1479ab3c60be38862e3cbf0fc1873871>
- python39Packages.spacy <https://gist.github.com/f321a1e09932a929399eacc16b205268>
- python39Packages.spacy-transformers <https://gist.github.com/91a8534057c3fad55823cdab3e0aef35>
- python39Packages.textacy <https://gist.github.com/b6d755902f35e27abdec8796833461f0>

  2 packages skipped due to time constraints:

- python38Packages.google-cloud-bigquery
- python38Packages.spacy-transformers

  15 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-storage
- python38Packages.google-resumable-media
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-resumable-media
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-google-auth-2.0.1

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-google-auth-2.0.1

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
