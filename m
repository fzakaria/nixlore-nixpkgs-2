From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-iam: 2.2.0 -> 2.3.1
Date: Sat, 07 Aug 2021 03:40:37 +0000
Message-ID: <132960.c894598861@nixpkgs.nixlore.dev>
In-Reply-To: <132960@nixpkgs.nixlore.dev>
References: <132960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132960#issuecomment-894598861
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132960` at bcd5f33a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.pathy <https://gist.github.com/858e6d0cb791a03f14e5be6429c51009>
- python39Packages.pathy <https://gist.github.com/f69f55eb6db1464725f3478084e3a752>

  14 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-storage
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-storage
- python39Packages.smart-open
- snakemake

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-iam/default.nix:5:3:
```
  |
5 | , pythonOlder
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132960` at bcd5f33a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python38Packages.pathy <https://gist.github.com/b447ced6d90d74ff836608272a260123>
- python38Packages.spacy <https://gist.github.com/205b2f2e1748ad81de2db0849525175e>
- python38Packages.textacy <https://gist.github.com/9afe29dc3818e41a4545fc3cc7477f6e>
- python39Packages.pathy <https://gist.github.com/cb91396c24e5a670d0696547f2be5dde>
- python39Packages.spacy <https://gist.github.com/9d663d7c29a186aabad3c0738a772729>
- python39Packages.spacy-transformers <https://gist.github.com/fc1893ba1720e3e5e820ec3534550755>
- python39Packages.textacy <https://gist.github.com/31f3dc01cd491a8b3679451dcbd99cb5>

  2 packages skipped due to time constraints:

- python38Packages.google-cloud-bigquery
- python38Packages.spacy-transformers

  13 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-storage
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-storage
- python39Packages.smart-open
- snakemake

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-iam/default.nix:5:3:
```
  |
5 | , pythonOlder
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
