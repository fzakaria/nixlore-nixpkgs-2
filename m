From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-storage: 1.42.0 -> 1.42.1
Date: Thu, 09 Sep 2021 05:37:25 +0000
Message-ID: <137158.c915778412@nixpkgs.nixlore.dev>
In-Reply-To: <137158@nixpkgs.nixlore.dev>
References: <137158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137158#issuecomment-915778412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137158` at cfe9aad7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  14 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

--------

Result of `nixpkgs-review pr 137158` at cfe9aad7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.spacy <https://gist.github.com/0ee752ad47f729438faad39753edb53c>
- python38Packages.textacy <https://gist.github.com/e59168dd499d58a3197a6dbbd14c3e4d>
- python39Packages.spacy <https://gist.github.com/860776152d7debcf28ac6bdfe0aae2bb>
- python39Packages.spacy-transformers <https://gist.github.com/a1200f7e75217091764f627de0120873>
- python39Packages.textacy <https://gist.github.com/543842c54816898e38f7b5e7b1f8bfb0>

  2 packages skipped due to time constraints:

- python38Packages.google-cloud-bigquery
- python38Packages.spacy-transformers

  13 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-storage
- python38Packages.pathy
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.pathy
- python39Packages.smart-open
- snakemake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
