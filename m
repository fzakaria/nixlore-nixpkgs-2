From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Mon, 01 Nov 2021 20:12:58 +0000
Message-ID: <143967.c956554937@nixpkgs.nixlore.dev>
In-Reply-To: <143967@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#issuecomment-956554937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143967` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

18 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxKernel.packages.linux_4_4.sysdig
- linuxKernel.packages.linux_4_9.sysdig
- linuxKernel.packages.linux_testing_bcachefs.sysdig
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_testing_bcachefs.sysdig
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.rl-coach

  9 packages failed to build and already failed to build on hydra master:

- linuxPackages_hardened.sysdig: log was empty
- linuxPackages_latest-libre.sysdig: log was empty
- python38Packages.einops: log was empty
- python38Packages.google-cloud-error-reporting: log was empty
- python38Packages.google-cloud-logging: log was empty
- python39Packages.einops: log was empty
- python39Packages.google-cloud-error-reporting: log was empty
- python39Packages.google-cloud-logging: log was empty
- rippled-validator-keys-tool: log was empty

  4 packages failed to build and are new build failures:

- fcitx5-mozc: log was empty
- (linuxPackages_5_10_hardened.sysdig): log was empty
- (linuxKernel.packages.linux_latest_libre.sysdig): log was empty
- tdesktop: log was empty

169 packages built:

- abseil-cpp
- beancount (python39Packages.beancount)
- bear
- charge-lnd
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- google-cloud-cpp
- grpc
- home-assistant
- kmymoney
- ledger2beancount
- lieer
- linuxKernel.packages.linux_4_14.sysdig
- linuxPackages_4_14_hardened.sysdig (linuxKernel.packages.linux_4_14_hardened.sysdig)
- linuxKernel.packages.linux_4_19.sysdig
- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages.sysdig (linuxKernel.packages.linux_5_10.sysdig)
- linuxKernel.packages.linux_5_14.sysdig
- linuxPackages_5_14_hardened.sysdig (linuxKernel.packages.linux_5_14_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_5_15.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- lndmanage
- murmur
- or-tools
- python38Packages.beancount
- python38Packages.beancount_docverif
- python38Packages.certbot-dns-google
- python38Packages.chirpstack-api
- python38Packages.cirq
- python38Packages.cirq-google
- python38Packages.drivelib
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-audit-log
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
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.googleapis-common-protos
- python38Packages.grpc-google-iam-v1
- python38Packages.oauthenticator
- python38Packages.ortools
- python38Packages.pathy
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.smart-open
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount_docverif
- python39Packages.certbot-dns-google
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.cirq-google
- python39Packages.drivelib
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-audit-log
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
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.googleapis-common-protos
- python39Packages.grpc-google-iam-v1
- python39Packages.oauthenticator
- python39Packages.ortools
- python39Packages.pathy
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- python39Packages.weboob
- python39Packages.woob
- qv2ray
- rippled
- snakemake
- sysdig
