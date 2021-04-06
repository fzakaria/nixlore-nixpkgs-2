From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python3Packages.google-*: upgrades
Date: Tue, 06 Apr 2021 08:07:59 +0000
Message-ID: <118542.c813920623@nixpkgs.nixlore.dev>
In-Reply-To: <118542@nixpkgs.nixlore.dev>
References: <118542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118542#issuecomment-813920623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118542` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

40 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python39Packages.dm-sonnet
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-container
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-datastore
- python39Packages.google-cloud-dlp
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-monitoring
- python39Packages.google-cloud-os-config
- python39Packages.google-cloud-pubsub
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.rl-coach
- python39Packages.skorch

  5 packages failed to build and already failed to build on hydra master:

- python38Packages.beancount_docverif: log was empty
- python38Packages.pywick: log was empty
- python39Packages.beancount_docverif: log was empty
- python39Packages.pywick: log was empty
- s3ql: log was empty

114 packages built:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- kmymoney
- ledger2beancount
- lieer
- lndmanage
- patroni
- python38Packages.chirpstack-api
- python38Packages.cirq
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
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
- python38Packages.google-cloud-testutils
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.google-resumable-media
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.gspread
- python38Packages.ignite
- python38Packages.kubernetes
- python38Packages.labelbox
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.rising
- python38Packages.slicer
- python38Packages.tensorboardx
- python38Packages.test-tube
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-core
- python39Packages.google-cloud-dns
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-logging
- python39Packages.google-cloud-org-policy
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-testutils
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-videointelligence
- python39Packages.google-resumable-media
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.gspread
- python39Packages.ignite
- python39Packages.kubernetes
- python39Packages.labelbox
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.rising
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube
- python39Packages.weboob
- wal_e
