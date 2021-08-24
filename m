From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.google-*: updates; fix depending packages
Date: Tue, 24 Aug 2021 10:35:03 +0000
Message-ID: <135435.c904524453@nixpkgs.nixlore.dev>
In-Reply-To: <135435@nixpkgs.nixlore.dev>
References: <135435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135435#issuecomment-904524453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135435` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

26 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pathy
- python38Packages.pymc3
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pathy
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  17 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- python38Packages.google-cloud-error-reporting: log was empty
- python38Packages.google-cloud-logging: log was empty
- python38Packages.pyro-ppl: log was empty
- python38Packages.pytorch: log was empty
- python38Packages.pytorch-lightning: log was empty
- python38Packages.pytorch-metric-learning: log was empty
- python38Packages.rising: log was empty
- python38Packages.slicer: log was empty
- python38Packages.tensorboardx: log was empty
- python38Packages.test-tube: log was empty
- python38Packages.torchgpipe: log was empty
- python38Packages.torchvision: log was empty
- python39Packages.google-cloud-error-reporting: log was empty
- python39Packages.google-cloud-logging: log was empty
- python39Packages.pytorch-metric-learning: log was empty
- python39Packages.test-tube: log was empty

  32 packages failed to build and are new build failures:

- gpt2tc: log was empty
- kmymoney: log was empty
- ocamlPackages.torch: log was empty
- python38Packages.baselines: log was empty
- python38Packages.cirq: log was empty
- python38Packages.cirq-google: log was empty
- python38Packages.edward: log was empty
- python38Packages.ignite: log was empty
- python38Packages.mask-rcnn: log was empty
- (python38Packages.pytorchWithoutCuda): log was empty
- python38Packages.scikit-tda: log was empty
- python38Packages.tflearn: log was empty
- python38Packages.umap-learn: log was empty
- python39Packages.baselines: log was empty
- python39Packages.cirq: log was empty
- python39Packages.cirq-google: log was empty
- python39Packages.edward: log was empty
- python39Packages.ignite: log was empty
- python39Packages.mask-rcnn: log was empty
- python39Packages.pyro-ppl: log was empty
- python39Packages.pytorch: log was empty
- (python39Packages.pytorchWithoutCuda): log was empty
- python39Packages.pytorch-lightning: log was empty
- python39Packages.rising: log was empty
- python39Packages.scikit-tda: log was empty
- python39Packages.slicer: log was empty
- python39Packages.tensorboardx: log was empty
- python39Packages.tflearn: log was empty
- python39Packages.torchgpipe: log was empty
- python39Packages.torchvision: log was empty
- python39Packages.umap-learn: log was empty
- tts: log was empty

136 packages built:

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
- privacyidea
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
- python38Packages.google-cloud-datacatalog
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
- python39Packages.google-cloud-datacatalog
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
- python39Packages.oauthenticator
- python39Packages.openshift
- python39Packages.pydrive
- python39Packages.smart-open
- python39Packages.weboob
- python39Packages.woob
- s3ql
- snakemake
