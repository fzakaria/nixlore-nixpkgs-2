From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp: 20200923.3 -> 20210324.1
Date: Sat, 22 May 2021 15:43:30 +0000
Message-ID: <124030.c846425808@nixpkgs.nixlore.dev>
In-Reply-To: <124030@nixpkgs.nixlore.dev>
References: <124030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124030#issuecomment-846425808
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124030` at c4b5c5c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflow-probability
- python38Packages.tensorflowWithCuda
- ...

  28 packages skipped due to time constraints:

- bear
- deja-dup
- duplicity
- duply
- fcitx5-mozc
- home-assistant
- kmymoney
- murmur
- or-tools
- python38Packages.baselines
- ...

  89 packages built successfully:

- abseil-cpp
- beancount (python38Packages.beancount)
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- grpc
- ledger2beancount
- lieer
- lndmanage
- python38Packages.beancount_docverif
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
- python38Packages.ortools
- python38Packages.pathy
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.beancount_docverif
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
- python39Packages.oauthenticator
- python39Packages.ortools
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob
- python39Packages.woob
- wal_e

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/science/math/or-tools/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 124030` at 5fe63fc3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages marked as broken and skipped:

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

  62 packages skipped due to time constraints:

- bear
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- fcitx5-mozc
- google-cloud-cpp
- gpt2tc
- home-assistant
- ...

  76 packages built successfully:

- abseil-cpp
- beancount (python38Packages.beancount)
- gcalcli
- git-annex-remote-googledrive
- grpc
- ledger2beancount
- lieer
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-datastore
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-error-reporting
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
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-websecurityscanner
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.oauthenticator
- python38Packages.ortools
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-videointelligence
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.ortools
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.woob
- wal_e

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/servers/rippled/default.nix:156:3:
```
    |
156 |   checkPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/libraries/science/math/or-tools/default.nix:36:3:
```
   |
36 |   configurePhase = ''
   |   ^
```
