From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: build shared
Date: Mon, 22 Mar 2021 03:05:45 +0000
Message-ID: <117160.c803729932@nixpkgs.nixlore.dev>
In-Reply-To: <117160@nixpkgs.nixlore.dev>
References: <117160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117160#issuecomment-803729932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117160` at f821b2a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.scikit-tda
- python38Packages.tensorflow-probability
- python38Packages.tensorflowWithCuda
- python39Packages.dm-sonnet
- ...

  3 packages failed to build:

- murmur <https://gist.github.com/33aec8c93b997f25a7ce0020e2aa6dca>
- python38Packages.cirq <https://gist.github.com/3c3aa54d8d4a6310ab73ac4a9293bd00>
- python39Packages.cirq <https://gist.github.com/34b91df550f1a0c30e3f4c39ae6ee503>

  18 packages skipped due to time constraints:

- kmymoney
- or-tools
- python38Packages.baselines
- python38Packages.edward
- python38Packages.labelbox
- python38Packages.mask-rcnn
- python38Packages.ortools
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tflearn
- python38Packages.umap-learn
- ...

  87 packages built successfully:

- abseil-cpp
- beancount (python38Packages.beancount)
- bear
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- fcitx5-mozc
- gcalcli
- grpc
- ledger2beancount
- lieer
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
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
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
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
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
- qv2ray
- wal_e

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix:1:60:
```
  |
1 | { lib, clangStdenv, fetchFromGitHub, fetchurl, fetchpatch, fetchgit
  |                                                            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117160` at f821b2a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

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

  1 package failed to build:

- murmur <https://gist.github.com/ddef95afc543ae7e9c89d8515a33cf6b>

  35 packages skipped due to time constraints:

- google-cloud-cpp
- kmymoney
- linuxPackages.sysdig (linuxPackages_5_4.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_5_10.sysdig
- linuxPackages_5_11.sysdig (linuxPackages_latest.sysdig)
- linuxPackages_latest_hardened.sysdig
- linuxPackages_latest_xen_dom0.sysdig
- linuxPackages_latest_xen_dom0_hardened.sysdig
- linuxPackages_lqx.sysdig
- ...

  93 packages built successfully:

- abseil-cpp
- beancount (python38Packages.beancount)
- bear
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- fcitx5-mozc
- gcalcli
- grpc
- ledger2beancount
- lieer
- linuxPackages_4_19.sysdig
- linuxPackages_hardened.sysdig
- linuxPackages_testing_bcachefs.sysdig
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.cirq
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
- python38Packages.labelbox
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.cirq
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
- python39Packages.labelbox
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
- wal_e

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix:1:60:
```
  |
1 | { lib, clangStdenv, fetchFromGitHub, fetchurl, fetchpatch, fetchgit
  |                                                            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
