From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.google-auth: add missing dependency on six
Date: Fri, 26 Feb 2021 08:20:10 +0000
Message-ID: <114384.c786488550@nixpkgs.nixlore.dev>
In-Reply-To: <114384@nixpkgs.nixlore.dev>
References: <114384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114384#issuecomment-786488550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114384` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

59 packages marked as broken and skipped:

- python37Packages.arviz
- python37Packages.dm-sonnet
- python37Packages.graph_nets
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.rl-coach
- python37Packages.skorch
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.skorch
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.google-auth-oauthlib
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
- python39Packages.gspread
- python39Packages.ignite
- python39Packages.kubernetes
- python39Packages.oauthenticator
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.pywick
- python39Packages.rising
- python39Packages.rl-coach
- python39Packages.shap
- python39Packages.skorch
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube

  3 packages failed to build and already failed to build on hydra master:

- python37Packages.shap: plain log <https://termbin.com/y44jn>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/bf829fc258cb6bfea8c1123fd9ebcc68/raw/index.html>
- python38Packages.shap: plain log <https://termbin.com/gos0>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/0d87487ce2db1e1217b5ba2f9c15b72f/raw/index.html>
- s3ql: plain log <https://termbin.com/y5pm>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d3e01b0e2b3b58a7f4eed29a700dda4b/raw/index.html>

157 packages built:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- kmymoney
- ledger2beancount
- lieer
- patroni
- python37Packages.beancount
- python37Packages.beancount_docverif
- python37Packages.cirq
- python37Packages.goobook
- python37Packages.google-api-core
- python37Packages.google-auth
- python37Packages.google-auth-httplib2
- python37Packages.google-auth-oauthlib
- python37Packages.google-cloud-access-context-manager
- python37Packages.google-cloud-asset
- python37Packages.google-cloud-automl
- python37Packages.google-cloud-bigquery
- python37Packages.google-cloud-bigquery-datatransfer
- python37Packages.google-cloud-bigtable
- python37Packages.google-cloud-container
- python37Packages.google-cloud-core
- python37Packages.google-cloud-dataproc
- python37Packages.google-cloud-datastore
- python37Packages.google-cloud-dlp
- python37Packages.google-cloud-dns
- python37Packages.google-cloud-error-reporting
- python37Packages.google-cloud-firestore
- python37Packages.google-cloud-iam
- python37Packages.google-cloud-iot
- python37Packages.google-cloud-kms
- python37Packages.google-cloud-language
- python37Packages.google-cloud-logging
- python37Packages.google-cloud-monitoring
- python37Packages.google-cloud-org-policy
- python37Packages.google-cloud-os-config
- python37Packages.google-cloud-pubsub
- python37Packages.google-cloud-redis
- python37Packages.google-cloud-resource-manager
- python37Packages.google-cloud-runtimeconfig
- python37Packages.google-cloud-secret-manager
- python37Packages.google-cloud-securitycenter
- python37Packages.google-cloud-spanner
- python37Packages.google-cloud-speech
- python37Packages.google-cloud-storage
- python37Packages.google-cloud-tasks
- python37Packages.google-cloud-testutils
- python37Packages.google-cloud-texttospeech
- python37Packages.google-cloud-trace
- python37Packages.google-cloud-translate
- python37Packages.google-cloud-videointelligence
- python37Packages.google-cloud-vision
- python37Packages.google-cloud-websecurityscanner
- python37Packages.google-resumable-media
- python37Packages.google_api_python_client
- python37Packages.gspread
- python37Packages.ignite
- python37Packages.kubernetes
- python37Packages.labelbox
- python37Packages.oauthenticator
- python37Packages.pydrive
- python37Packages.pywick
- python37Packages.rising
- python37Packages.slicer
- python37Packages.tensorboardx
- python37Packages.test-tube
- python37Packages.weboob
- python38Packages.beancount_docverif
- python38Packages.cirq
- python38Packages.goobook
- python38Packages.google-api-core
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
- python38Packages.google_api_python_client
- python38Packages.gspread
- python38Packages.ignite
- python38Packages.kubernetes
- python38Packages.labelbox
- python38Packages.oauthenticator
- python38Packages.pydrive
- python38Packages.pywick
- python38Packages.rising
- python38Packages.slicer
- python38Packages.tensorboardx
- python38Packages.test-tube
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.cirq
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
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
- python39Packages.google_api_python_client
- python39Packages.pydrive
- python39Packages.weboob
- tuijam
- wal_e

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

patroni:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'cdiff' doesn't match anything in file 'requirements.txt'
substituteStream(): WARNING: pattern 'cdiff' doesn't match anything in file 'tests/test_ctl.py'
```
Please check the offending substituteInPlace for typos or changes in source.
