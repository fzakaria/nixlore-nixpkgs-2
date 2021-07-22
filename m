From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.38.1 -> 1.39.0
Date: Thu, 22 Jul 2021 09:00:35 +0000
Message-ID: <131021.c884758627@nixpkgs.nixlore.dev>
In-Reply-To: <131021@nixpkgs.nixlore.dev>
References: <131021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131021#issuecomment-884758627
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131021` at cae1f984 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  9 packages failed to build:

- python38Packages.cirq-google <https://gist.github.com/875fec45a905c11fc9f7f52edf921109>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/eb7111cd3940632d845933b8e4d05308>
- python38Packages.google-cloud-logging <https://gist.github.com/27cb25c0a489a6df88f561a2be7f43db>
- python38Packages.pathy <https://gist.github.com/d65acd1cef708a5e5ab2ca1762505653>
- python38Packages.skein <https://gist.github.com/618c8525a6a22c38b763a6f51100f850>
- python39Packages.cirq-google <https://gist.github.com/01ebd6631f3e432c80336492f4cfa94f>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/b74b629c621be69ff376b080f49fd4c6>
- python39Packages.google-cloud-logging <https://gist.github.com/36c8e601aecf3da36d454184004619a7>
- python39Packages.skein <https://gist.github.com/730ba10aff736f77b258c326d4a7402f>

  63 packages skipped due to time constraints:

- home-assistant
- kmymoney
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.cirq
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- ...

  133 packages built successfully:

- beancount (python39Packages.beancount)
- bear
- charge-lnd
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
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.drivelib
- python38Packages.gensim
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-firestore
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
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.smart-open
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.drivelib
- python39Packages.gensim
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-firestore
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
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.grpcio
- python39Packages.grpcio-gcp
- python39Packages.grpcio-tools
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.smart-open
- python39Packages.weboob
- python39Packages.woob
- snakemake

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
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131021` at cae1f984 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig

  12 packages failed to build:

- python38Packages.google-cloud-error-reporting <https://gist.github.com/741ef3275f1c3a873b29e069372f2524>
- python38Packages.google-cloud-logging <https://gist.github.com/b0705105f6807dbd689367fd87afc60b>
- python38Packages.pathy <https://gist.github.com/8bcc91eeb2f789ec1956860a09fbafdf>
- python38Packages.skein <https://gist.github.com/02eae17d3d2715364fa0dbba6b577659>
- python38Packages.spacy <https://gist.github.com/7ce9fc7977ebdff529f9ada989195690>
- python38Packages.textacy <https://gist.github.com/6516f21eb4214d43945b42d6f6dd01e9>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/95bbd60f19bccfa304b7a54960e6db17>
- python39Packages.google-cloud-logging <https://gist.github.com/3f458fbfbead7166d81c795b16fa1222>
- python39Packages.pathy <https://gist.github.com/2df82af47f2bc29c93b9bbde0ccb4819>
- python39Packages.skein <https://gist.github.com/963858cb315cb7725e2b7c545f80725a>
- python39Packages.spacy <https://gist.github.com/2f2cc2be1cfc37c401972ad2892f9aa8>
- python39Packages.textacy <https://gist.github.com/ec8c4493375d984dcddd4df996fe0226>

  97 packages skipped due to time constraints:

- bear
- deja-dup
- google-cloud-cpp
- gpt2tc
- home-assistant
- kmymoney
- linuxPackages-libre.sysdig
- linuxPackages.sysdig (linuxPackages_5_10.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- ...

  130 packages built successfully:

- beancount (python39Packages.beancount)
- charge-lnd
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
- opensnitch-ui
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.cirq-google
- python38Packages.drivelib
- python38Packages.gensim
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-firestore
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
- python38Packages.smart-open
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.cirq-google
- python39Packages.drivelib
- python39Packages.gensim
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-firestore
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
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.grpcio
- python39Packages.grpcio-gcp
- python39Packages.grpcio-tools
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.smart-open
- python39Packages.weboob
- python39Packages.woob
- snakemake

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
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
