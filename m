From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datasets: 1.8.0 -> 1.11.0
Date: Sun, 01 Aug 2021 10:19:20 +0000
Message-ID: <132294.c890490969@nixpkgs.nixlore.dev>
In-Reply-To: <132294@nixpkgs.nixlore.dev>
References: <132294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132294#issuecomment-890490969
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132294` at 8599f974 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.spacy-transformers
- python39Packages.spacy-transformers

  4 packages failed to build:

- python38Packages.tokenizers <https://gist.github.com/8a7170be8df369e65794689b494375cd>
- python38Packages.transformers <https://gist.github.com/352f307625447c64c52d9a9b4634e63f>
- python39Packages.tokenizers <https://gist.github.com/3c01ad46c337fd905aab83ac2b6779dd>
- python39Packages.transformers <https://gist.github.com/b458e8b166f9b4c3d4620fec74ffd2ed>

  2 packages built successfully:

- python38Packages.datasets
- python39Packages.datasets

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'huggingface_hub==0.0.2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datasets/default.nix:58:0:
```
   |
58 |     description = "Fast, efficient, open-access datasets and evaluation metrics for natural language processing";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"tqdm>=4.27,<4.50.0"' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datasets/default.nix:58:0:
```
   |
58 |     description = "Fast, efficient, open-access datasets and evaluation metrics for natural language processing";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132294` at 8599f974 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python39Packages.spacy-transformers <https://gist.github.com/b78c2a629c83be1fe9c2a93fae2c1624>
- python39Packages.tokenizers <https://gist.github.com/e8e9f2fb526af341b83e4a3ebd83fc43>
- python39Packages.transformers <https://gist.github.com/024888161089012949269ddae54fe8de>

  4 packages skipped due to time constraints:

- python38Packages.datasets
- python38Packages.spacy-transformers
- python38Packages.tokenizers
- python38Packages.transformers

  1 package built successfully:

- python39Packages.datasets

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'huggingface_hub==0.0.2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datasets/default.nix:58:0:
```
   |
58 |     description = "Fast, efficient, open-access datasets and evaluation metrics for natural language processing";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"tqdm>=4.27,<4.50.0"' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datasets/default.nix:58:0:
```
   |
58 |     description = "Fast, efficient, open-access datasets and evaluation metrics for natural language processing";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
