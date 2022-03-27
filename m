From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.google-auth: 2.6.0 -> 2.6.2
Date: Sun, 27 Mar 2022 22:35:02 +0000
Message-ID: <165983.c1080033458@nixpkgs.nixlore.dev>
In-Reply-To: <165983@nixpkgs.nixlore.dev>
References: <165983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165983#issuecomment-1080033458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165983` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pywick
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch

  5 packages failed to build and already failed to build on hydra master:

- dvc-with-remotes: plain log <https://termbin.com/ui8j>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/27519a60b56406324920fdd6eb36e613/raw/index.html>
- python310Packages.google-cloud-bigquery: plain log <https://termbin.com/mqcj>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/ad64c6a32aa6382be119072084a4eb64/raw/index.html>
- python39Packages.elegy: log was empty
- python39Packages.google-cloud-bigquery: plain log <https://termbin.com/fr69>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/32f75e44f9e4f42e2a3f996dfd7418ed/raw/index.html>
- python39Packages.treex: log was empty

  11 packages failed to build and are new build failures:

- python310Packages.woob: plain log <https://termbin.com/00y9e>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5ee3b7a3699da144d0cad1ce9e2842b2/raw/index.html>
- python39Packages.augmax: log was empty
- python39Packages.boxx: log was empty
- python39Packages.bpycv: log was empty
- python39Packages.dm-haiku: log was empty
- python39Packages.einops: log was empty
- python39Packages.flax: log was empty
- python39Packages.optax: log was empty
- python39Packages.torch-tb-profiler: log was empty
- python39Packages.torchinfo: log was empty
- python39Packages.zcs: log was empty

170 packages built:

- beancount (python39Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- git-annex-remote-googledrive
- goobook (python39Packages.goobook)
- home-assistant-component-tests.google
- home-assistant-component-tests.google_pubsub
- home-assistant-component-tests.nest
- kmymoney
- kube-hunter
- lbdb
- ledger2beancount
- lieer
- patroni
- privacyidea
- python310Packages.beancount
- python310Packages.beancount_docverif
- python310Packages.certbot-dns-google
- python310Packages.chirpstack-api
- python310Packages.cirq
- python310Packages.cirq-google
- python310Packages.drivelib
- python310Packages.gcsfs
- python310Packages.gensim
- python310Packages.goobook
- python310Packages.google-api-core
- python310Packages.google-api-python-client
- python310Packages.google-auth
- python310Packages.google-auth-httplib2
- python310Packages.google-auth-oauthlib
- python310Packages.google-cloud-access-context-manager
- python310Packages.google-cloud-appengine-logging
- python310Packages.google-cloud-asset
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-bigquery-datatransfer
- python310Packages.google-cloud-bigquery-logging
- python310Packages.google-cloud-bigtable
- python310Packages.google-cloud-container
- python310Packages.google-cloud-core
- python310Packages.google-cloud-datacatalog
- python310Packages.google-cloud-dataproc
- python310Packages.google-cloud-datastore
- python310Packages.google-cloud-dlp
- python310Packages.google-cloud-dns
- python310Packages.google-cloud-error-reporting
- python310Packages.google-cloud-firestore
- python310Packages.google-cloud-iam
- python310Packages.google-cloud-iam-logging
- python310Packages.google-cloud-iot
- python310Packages.google-cloud-kms
- python310Packages.google-cloud-language
- python310Packages.google-cloud-logging
- python310Packages.google-cloud-monitoring
- python310Packages.google-cloud-org-policy
- python310Packages.google-cloud-os-config
- python310Packages.google-cloud-pubsub
- python310Packages.google-cloud-redis
- python310Packages.google-cloud-resource-manager
- python310Packages.google-cloud-runtimeconfig
- python310Packages.google-cloud-secret-manager
- python310Packages.google-cloud-securitycenter
- python310Packages.google-cloud-spanner
- python310Packages.google-cloud-speech
- python310Packages.google-cloud-storage
- python310Packages.google-cloud-tasks
- python310Packages.google-cloud-testutils
- python310Packages.google-cloud-texttospeech
- python310Packages.google-cloud-trace
- python310Packages.google-cloud-translate
- python310Packages.google-cloud-videointelligence
- python310Packages.google-cloud-vision
- python310Packages.google-cloud-websecurityscanner
- python310Packages.google-nest-sdm
- python310Packages.google-resumable-media
- python310Packages.gspread
- python310Packages.keyrings-google-artifactregistry-auth
- python310Packages.kubernetes
- python310Packages.oauthenticator
- python310Packages.openshift
- python310Packages.pathy
- python310Packages.pydrive
- python310Packages.pydrive2
- python310Packages.smart-open
- python310Packages.weboob
- python39Packages.beancount_docverif
- python39Packages.certbot-dns-google
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.cirq-google
- python39Packages.drivelib
- python39Packages.ffcv
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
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
- python39Packages.google-cloud-error-reporting
- python39Packages.google-cloud-firestore
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-iam-logging
- python39Packages.google-cloud-iot
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-language
- python39Packages.google-cloud-logging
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
- python39Packages.google-nest-sdm
- python39Packages.google-resumable-media
- python39Packages.gspread
- python39Packages.ignite
- python39Packages.keyrings-google-artifactregistry-auth
- python39Packages.kubernetes
- python39Packages.oauthenticator
- python39Packages.objax
- python39Packages.openshift
- python39Packages.pathy
- python39Packages.pydrive
- python39Packages.pydrive2
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.rising
- python39Packages.slicer
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.stanza
- python39Packages.test-tube
- python39Packages.textacy
- python39Packages.weboob
- python39Packages.woob
- s3ql
- snakemake
- wal_e

---

python310Packages.woob failed because of unstable network on my end.

python3Packages.google-cloud-bigquery is fixed in #166011
