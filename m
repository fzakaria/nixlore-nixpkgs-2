From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Update python3Packages.google*
Date: Mon, 16 Aug 2021 10:26:48 +0000
Message-ID: <133298.c899400849@nixpkgs.nixlore.dev>
In-Reply-To: <133298@nixpkgs.nixlore.dev>
References: <133298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133298#issuecomment-899400849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133298` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

18 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch

  19 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- python38Packages.gcsfs: log was empty
- python38Packages.google-cloud-error-reporting: log was empty
- python38Packages.google-cloud-logging: log was empty
- python38Packages.pathy: log was empty
- python38Packages.pytorch-metric-learning: log was empty
- python38Packages.spacy: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.textacy: log was empty
- python39Packages.gcsfs: log was empty
- python39Packages.google-cloud-bigquery: log was empty
- python39Packages.google-cloud-error-reporting: log was empty
- python39Packages.google-cloud-logging: log was empty
- python39Packages.pathy: log was empty
- python39Packages.pytorch-metric-learning: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty
- s3ql: log was empty

  21 packages failed to build and are new build failures:

- dvc-with-remotes: log was empty
- python38Packages.baselines: log was empty
- python38Packages.edward: log was empty
- python38Packages.gensim: log was empty
- python38Packages.google-cloud-automl: log was empty
- python38Packages.google-cloud-bigquery: log was empty
- python38Packages.google-cloud-resource-manager: log was empty
- python38Packages.google-cloud-storage: log was empty
- python38Packages.ignite: log was empty
- python38Packages.mask-rcnn: log was empty
- python38Packages.scikit-tda: log was empty
- python38Packages.smart-open: log was empty
- python38Packages.tflearn: log was empty
- python38Packages.umap-learn: log was empty
- python39Packages.gensim: log was empty
- python39Packages.google-cloud-automl: log was empty
- python39Packages.google-cloud-resource-manager: log was empty
- python39Packages.google-cloud-storage: log was empty
- python39Packages.ignite: log was empty
- python39Packages.smart-open: log was empty
- snakemake: log was empty

150 packages built:

- beancount (python39Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- git-annex-remote-googledrive
- gpt2tc
- kmymoney
- ledger2beancount
- lieer
- privacyidea
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.chirpstack-api
- python38Packages.cirq
- python38Packages.cirq-google
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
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
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-speech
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
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.rising
- python38Packages.slicer
- python38Packages.tensorboardx
- python38Packages.test-tube
- python38Packages.torchgpipe
- python38Packages.torchvision
- python38Packages.weboob
- python38Packages.woob
- python39Packages.baselines
- python39Packages.beancount_docverif
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.cirq-google
- python39Packages.drivelib
- python39Packages.edward
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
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
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-spanner
- python39Packages.google-cloud-speech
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
- python39Packages.mask-rcnn
- python39Packages.oauthenticator
- python39Packages.openshift
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.pytorch-lightning
- python39Packages.rising
- python39Packages.scikit-tda
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube
- python39Packages.tflearn
- python39Packages.torchgpipe
- python39Packages.torchvision
- python39Packages.umap-learn
- python39Packages.weboob
- python39Packages.woob
- tts
