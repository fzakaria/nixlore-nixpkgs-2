From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.37.0 -> 1.37.1
Date: Fri, 30 Apr 2021 17:37:19 +0000
Message-ID: <121292.c830251862@nixpkgs.nixlore.dev>
In-Reply-To: <121292@nixpkgs.nixlore.dev>
References: <121292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121292#issuecomment-830251862
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121292` at 731d6685 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pytorchWithCuda
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skein
- ...

  9 packages failed to build:

- deja-dup <https://gist.github.com/c9c1a799677d7db96b0ccdfca51d10f6>
- python38Packages.beancount_docverif <https://gist.github.com/ee9d68b40c78e9f2e937f9154462488e>
- python38Packages.cirq <https://gist.github.com/0126c3f8d26552d2bd4e92c84492780b>
- python38Packages.labelbox <https://gist.github.com/34c161422e5edb9383c2a4934e27fd8f>
- python38Packages.oauthenticator <https://gist.github.com/9a17d85f38367f1f74bc2d7834b8f4f0>
- python39Packages.beancount_docverif <https://gist.github.com/29778c1ea32241da504a8f461efcdb9e>
- python39Packages.cirq <https://gist.github.com/94ca013a17508777e305afab3ff98066>
- python39Packages.labelbox <https://gist.github.com/a2d642d02aba5762ce99299d566d6583>
- python39Packages.oauthenticator <https://gist.github.com/29c64f14e17c20003e23824beb18f040>

  38 packages skipped due to time constraints:

- kmymoney
- python38Packages.baselines
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pywick
- python38Packages.rising
- ...

  95 packages built successfully:

- beancount (python38Packages.beancount)
- bear
- cinnamon.warpinator
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- grpc
- ledger2beancount
- lieer
- lndmanage
- murmur
- opensnitch-ui
- python38Packages.chirpstack-api
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-error-reporting
- python38Packages.google-cloud-firestore
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-logging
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
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.grpcio
- python38Packages.grpcio-gcp
- python38Packages.grpcio-tools
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.chirpstack-api
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-videointelligence
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.grpcio
- python39Packages.grpcio-gcp
- python39Packages.grpcio-tools
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
- python39Packages.woob
- qv2ray
- wal_e

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/grpcio-tools/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121292` at 731d6685 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- linuxPackages-libre.sysdig
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_latest-libre.sysdig
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- ...

  5 packages failed to build:

- python38Packages.beancount_docverif <https://gist.github.com/43fb2b6145e01a442aa68a576bc0a602>
- python38Packages.labelbox <https://gist.github.com/29b49c3f74dabcac5c2688b9b902dad6>
- python39Packages.beancount_docverif <https://gist.github.com/1d843a80d89788f1d6d4a5c43785d69e>
- python39Packages.labelbox <https://gist.github.com/52f8834bcfeabf86fc638b55ab8fc195>
- python39Packages.oauthenticator <https://gist.github.com/a4d1961b7e59b8226673f60f61c62e54>

  60 packages skipped due to time constraints:

- google-cloud-cpp
- gpt2tc
- kmymoney
- linuxPackages.sysdig (linuxPackages_5_10.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_5_11.sysdig (linuxPackages_latest.sysdig)
- linuxPackages_5_4.sysdig
- linuxPackages_hardened.sysdig
- linuxPackages_latest_hardened.sysdig
- ...

  99 packages built successfully:

- beancount (python38Packages.beancount)
- bear
- cinnamon.warpinator
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- grpc
- ledger2beancount
- lieer
- linuxPackages_lqx.sysdig
- linuxPackages_xanmod.sysdig
- lndmanage
- murmur
- opensnitch-ui
- python38Packages.chirpstack-api
- python38Packages.cirq
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-error-reporting
- python38Packages.google-cloud-firestore
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-logging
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
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.grpcio
- python38Packages.grpcio-gcp
- python38Packages.grpcio-tools
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-videointelligence
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.grpcio
- python39Packages.grpcio-gcp
- python39Packages.grpcio-tools
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
- python39Packages.woob
- wal_e

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/grpcio-tools/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
