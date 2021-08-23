From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.google-*: updates; fix depending packages
Date: Mon, 23 Aug 2021 22:49:46 +0000
Message-ID: <135435.c904185475@nixpkgs.nixlore.dev>
In-Reply-To: <135435@nixpkgs.nixlore.dev>
References: <135435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135435#issuecomment-904185475
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135435` at 3f9ad235 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.tensorflowWithCuda
- python39Packages.textacy

  18 packages failed to build:

- python38Packages.cirq <https://gist.github.com/a46dd326e0e7c1bf7a64c6ab815b19fc>
- python38Packages.cirq-google <https://gist.github.com/0e0b5cde3eefa5cda4b4d75a3e1d0730>
- python38Packages.google-cloud-access-context-manager <https://gist.github.com/a38b5e78566d15dbbdab0c9fac39a1d8>
- python38Packages.google-cloud-asset <https://gist.github.com/ec547984baebefbfb20938530557b914>
- python38Packages.google-cloud-bigquery <https://gist.github.com/4ae3f84bab7dcd39574fc0a23809de46>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/9bfe29084141197f792bf9cc54072a52>
- python38Packages.google-cloud-firestore <https://gist.github.com/52a9a71c90c463ef5bad351dd043855d>
- python38Packages.google-cloud-logging <https://gist.github.com/59fac1c5c2c499bd991b6168173cb8cb>
- python38Packages.pathy <https://gist.github.com/5a6cdcb6f48ac8f764d47953f0458949>
- python39Packages.cirq <https://gist.github.com/7d0e556298a1655abff6dff5bdefe792>
- python39Packages.cirq-google <https://gist.github.com/f4477d3bf064ab7bb4a845166607d39f>
- python39Packages.google-cloud-access-context-manager <https://gist.github.com/85f5a85eaa3eec30c7843b6b7dc1262b>
- python39Packages.google-cloud-asset <https://gist.github.com/dd27d1bc71e64011cd259d9df26a1d7f>
- python39Packages.google-cloud-bigquery <https://gist.github.com/63556d5824eaf0ee53f9e3001a62b3e4>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/9748661b59dadf15cd69ec3a6042d9a3>
- python39Packages.google-cloud-firestore <https://gist.github.com/320ec68293a86ef8591b5462f21f2029>
- python39Packages.google-cloud-logging <https://gist.github.com/15a2feefc3b744bb92aab3159bd1ed23>
- python39Packages.pathy <https://gist.github.com/dab938cd3b3b5d4542ca46853e15c395>

  62 packages skipped due to time constraints:

- home-assistant
- kmymoney
- libtensorflow
- privacyidea
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- ...

  126 packages built successfully:

- beancount (python39Packages.beancount)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- ledger2beancount
- lieer
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.drivelib
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-datacatalog
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iam-logging
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-monitoring
- python38Packages.google-cloud-org-policy
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-resource-manager
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-testutils
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.google-resumable-media
- python38Packages.gspread
- python38Packages.kubernetes
- python38Packages.oauthenticator
- python38Packages.openshift
- python38Packages.pydrive
- python38Packages.smart-open
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.drivelib
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-core
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iam-logging
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-monitoring
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-os-config
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-testutils
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.google-resumable-media
- python39Packages.gspread
- python39Packages.kubernetes
- python39Packages.openshift
- python39Packages.pydrive
- python39Packages.smart-open
- python39Packages.weboob
- python39Packages.woob
- s3ql
- snakemake

  7 suggestions:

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
- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-api-core/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/google-auth/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:4:3:
```
  |
4 | , pythonOlder
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
