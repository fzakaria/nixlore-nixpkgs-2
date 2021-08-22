From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-resumable-media: 1.3.3 -> 2.0.0
Date: Sun, 22 Aug 2021 08:12:23 +0000
Message-ID: <135141.c903231406@nixpkgs.nixlore.dev>
In-Reply-To: <135141@nixpkgs.nixlore.dev>
References: <135141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135141#issuecomment-903231406
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135141` at 51884a77 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.pathy <https://gist.github.com/99e591f6ba4703f97b87f6f9e301ced1>
- python39Packages.pathy <https://gist.github.com/7b8db1f31eece9e9ca0fa9cb88815590>

  14 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-resumable-media
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-resumable-media
- python39Packages.smart-open
- snakemake

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-google-auth-1.34.0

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

- python3.8-google-auth-1.34.0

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

--------

Result of `nixpkgs-review pr 135141` at 51884a77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.pathy <https://gist.github.com/e44b94ce7594068dd9bf9f0603fa07e9>
- python38Packages.spacy <https://gist.github.com/711d1748fe6a7067db0638a1d6ab86e9>
- python38Packages.textacy <https://gist.github.com/7325cb670dca4f14a0f525d59ef4e9a8>
- python39Packages.pathy <https://gist.github.com/aa8fa2e6a7cb2dd97bc61f63a2787488>
- python39Packages.spacy <https://gist.github.com/1ecaa6ca9b55dd85361ab51013e18810>
- python39Packages.textacy <https://gist.github.com/9f3a87ee60c6b2e9df4591b29d135ce6>

  4 packages skipped due to time constraints:

- python38Packages.google-cloud-bigquery
- python38Packages.spacy-transformers
- python39Packages.google-cloud-bigquery
- python39Packages.spacy-transformers

  12 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-storage
- python38Packages.google-resumable-media
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-storage
- python39Packages.google-resumable-media
- python39Packages.smart-open
- snakemake

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-google-auth-1.34.0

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

- python3.8-google-auth-1.34.0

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
