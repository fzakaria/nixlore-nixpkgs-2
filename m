From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-resumable-media: 2.0.2 -> 2.0.3
Date: Wed, 22 Sep 2021 06:11:27 +0000
Message-ID: <138899.c924616774@nixpkgs.nixlore.dev>
In-Reply-To: <138899@nixpkgs.nixlore.dev>
References: <138899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138899#issuecomment-924616774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138899` at e5c9a742 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'google-crc32c >= 1.0, <= 1.1.2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/google-resumable-media/default.nix:46:0:
```
   |
46 |     description = "Utilities for Google Media Downloads and Resumable Uploads";
   | ^
```
--------

Result of `nixpkgs-review pr 138899` at e5c9a742 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.spacy <https://gist.github.com/3f59db881b462f027148906b422e4990>
- python38Packages.spacy-transformers <https://gist.github.com/00cb75d514f0060a2a8fc0d98893ce3c>
- python38Packages.textacy <https://gist.github.com/2c99f471cde309fdf56191eaae380827>
- python39Packages.spacy <https://gist.github.com/484d1b6b5b928f3645f2a4dbc3e97c17>
- python39Packages.spacy-transformers <https://gist.github.com/4d9272bacf08eaf5c21aa931c4d700b3>
- python39Packages.textacy <https://gist.github.com/e68e639f13826ac6b382d3f8366654a4>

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

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'google-crc32c >= 1.0, <= 1.1.2' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/google-resumable-media/default.nix:46:0:
```
   |
46 |     description = "Utilities for Google Media Downloads and Resumable Uploads";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
