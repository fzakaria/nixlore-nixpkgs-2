From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.googleapis-common-protos: 1.54.0 -> 1.56.0
Date: Sun, 27 Mar 2022 23:25:41 +0000
Message-ID: <165986.c1080043114@nixpkgs.nixlore.dev>
In-Reply-To: <165986@nixpkgs.nixlore.dev>
References: <165986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165986#issuecomment-1080043114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165986` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- dvc-with-remotes: plain log <https://termbin.com/dj3p>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/36c79679e0e6800c406935e901730620/raw/index.html>
- python310Packages.google-cloud-bigquery: log was empty
- python39Packages.google-cloud-bigquery: plain log <https://termbin.com/45ks>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/1f215ec00dbfca3b64e507a935e39fd7/raw/index.html>

  10 packages failed to build and are new build failures:

- python310Packages.gcsfs: log was empty
- python310Packages.gensim: log was empty
- python310Packages.google-cloud-automl: log was empty
- python310Packages.google-cloud-iot: plain log <https://termbin.com/n6sj>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5064e5dc30bd764e33d17cff43ebb892/raw/index.html>
- python310Packages.google-cloud-kms: plain log <https://termbin.com/j6jv>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/9f6f1b06aa27edf6436ebbe645a81379/raw/index.html>
- python310Packages.google-cloud-language: plain log <https://termbin.com/c4ta>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/54290561c073ece456276529339fef2a/raw/index.html>
- python310Packages.google-cloud-monitoring: plain log <https://termbin.com/bks9>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/45bc72683a2814bf4bb89b7b52849a8d/raw/index.html>
- python310Packages.google-cloud-storage: log was empty
- python310Packages.pathy: log was empty
- python310Packages.smart-open: log was empty

143 packages built:

- beancount (python39Packages.beancount)
- charge-lnd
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
- lbdb
- ledger2beancount
- lieer
- lndmanage
- python310Packages.beancount
- python310Packages.beancount_docverif
- python310Packages.certbot-dns-google
- python310Packages.chirpstack-api
- python310Packages.cirq
- python310Packages.cirq-google
- python310Packages.drivelib
- python310Packages.goobook
- python310Packages.google-api-core
- python310Packages.google-api-python-client
- python310Packages.google-cloud-access-context-manager
- python310Packages.google-cloud-appengine-logging
- python310Packages.google-cloud-asset
- python310Packages.google-cloud-audit-log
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
- python310Packages.google-cloud-logging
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
- python310Packages.google-cloud-tasks
- python310Packages.google-cloud-texttospeech
- python310Packages.google-cloud-trace
- python310Packages.google-cloud-translate
- python310Packages.google-cloud-videointelligence
- python310Packages.google-cloud-vision
- python310Packages.google-cloud-websecurityscanner
- python310Packages.google-nest-sdm
- python310Packages.googleapis-common-protos
- python310Packages.grpc-google-iam-v1
- python310Packages.grpcio-status
- python310Packages.oauthenticator
- python310Packages.proto-plus
- python310Packages.pydrive
- python310Packages.pydrive2
- python310Packages.weboob
- python310Packages.woob
- python39Packages.apache-beam
- python39Packages.beancount_docverif
- python39Packages.certbot-dns-google
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.cirq-google
- python39Packages.drivelib
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-audit-log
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
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-translate
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.google-nest-sdm
- python39Packages.googleapis-common-protos
- python39Packages.grpc-google-iam-v1
- python39Packages.grpcio-status
- python39Packages.oauthenticator
- python39Packages.pathy
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.pydrive2
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- python39Packages.weboob
- python39Packages.woob
- snakemake
- wal_e

----

manually verified the failing things and everything works except google-cloud-bigquery which is already fixed in another PR.
