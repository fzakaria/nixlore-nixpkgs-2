From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.36.4 -> 1.37.0
Date: Thu, 08 Apr 2021 14:02:48 +0000
Message-ID: <118808.c815851359@nixpkgs.nixlore.dev>
In-Reply-To: <118808@nixpkgs.nixlore.dev>
References: <118808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118808#issuecomment-815851359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118808` at 61d28e7f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  5 packages failed to build:

- python38Packages.beancount_docverif <https://gist.github.com/80bbbff718136c8f5764d2df9ffb73fb>
- python38Packages.cirq <https://gist.github.com/42caf0be7c3ce4166335a87489ae7cb6>
- python38Packages.oauthenticator <https://gist.github.com/767eeccc01125387f9fa29844cf63f60>
- python39Packages.beancount_docverif <https://gist.github.com/a22215f103abebbfe689cdd83aac58ff>
- python39Packages.cirq <https://gist.github.com/67328e614edc102c7268c81d6869b176>

  40 packages skipped due to time constraints:

- kmymoney
- python38Packages.baselines
- python38Packages.edward
- python38Packages.labelbox
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pywick
- ...

  95 packages built successfully:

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
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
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

Result of `nixpkgs-review pr 118808` at 61d28e7f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  2 packages failed to build:

- python38Packages.beancount_docverif <https://gist.github.com/3eda1164dc2c6d197aefec6dbe453ae5>
- python39Packages.beancount_docverif <https://gist.github.com/17f0085c5b70f3f956725f06bf6f6601>

  63 packages skipped due to time constraints:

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

  101 packages built successfully:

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
- linuxPackages_latest_xen_dom0.sysdig
- linuxPackages_zen.sysdig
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
- python38Packages.labelbox
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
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
- python39Packages.labelbox
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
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
