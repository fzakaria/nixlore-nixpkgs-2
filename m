From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.protobuf: fix tests
Date: Mon, 16 Jan 2023 23:00:35 +0000
Message-ID: <210914.r1250721160@nixpkgs.nixlore.dev>
In-Reply-To: <210914@nixpkgs.nixlore.dev>
References: <210914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210914#pullrequestreview-1250721160
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this fixes the build on x86_64-linux (compared to master which currently fails this build)

There's still a lot of failures from nixpkgs-review but those are also broken on master, so this is still a big improvement

Result of `nixpkgs-review pr 210914` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.cntk
- python311Packages.worldengine

  95 packages failed to build:

- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python311Packages.apache-beam
- python311Packages.augmax
- python311Packages.beancount
- python311Packages.beancount_docverif
- python311Packages.betterproto
- python311Packages.cairo-lang
- python311Packages.certbot-dns-google
- python311Packages.chirpstack-api
- python311Packages.cirq
- python311Packages.cirq-google
- python311Packages.django-storages
- python311Packages.drivelib
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.einops
- python311Packages.gcsfs
- python311Packages.gensim
- python311Packages.goobook
- python311Packages.google-api-core
- python311Packages.google-api-python-client
- python311Packages.google-cloud-access-context-manager
- python311Packages.google-cloud-appengine-logging
- python311Packages.google-cloud-asset
- python311Packages.google-cloud-automl
- python311Packages.google-cloud-bigquery
- python311Packages.google-cloud-bigquery-datatransfer
- python311Packages.google-cloud-bigquery-logging
- python311Packages.google-cloud-bigquery-storage
- python311Packages.google-cloud-bigtable
- python311Packages.google-cloud-compute
- python311Packages.google-cloud-container
- python311Packages.google-cloud-core
- python311Packages.google-cloud-datacatalog
- python311Packages.google-cloud-dataproc
- python311Packages.google-cloud-datastore
- python311Packages.google-cloud-dlp
- python311Packages.google-cloud-dns
- python311Packages.google-cloud-error-reporting
- python311Packages.google-cloud-firestore
- python311Packages.google-cloud-iam
- python311Packages.google-cloud-iam-logging
- python311Packages.google-cloud-iot
- python311Packages.google-cloud-kms
- python311Packages.google-cloud-language
- python311Packages.google-cloud-logging
- python311Packages.google-cloud-monitoring
- python311Packages.google-cloud-org-policy
- python311Packages.google-cloud-os-config
- python311Packages.google-cloud-pubsub
- python311Packages.google-cloud-redis
- python311Packages.google-cloud-resource-manager
- python311Packages.google-cloud-runtimeconfig
- python311Packages.google-cloud-secret-manager
- python311Packages.google-cloud-securitycenter
- python311Packages.google-cloud-spanner
- python311Packages.google-cloud-speech
- python311Packages.google-cloud-storage
- python311Packages.google-cloud-tasks
- python311Packages.google-cloud-texttospeech
- python311Packages.google-cloud-trace
- python311Packages.google-cloud-translate
- python311Packages.google-cloud-videointelligence
- python311Packages.google-cloud-vision
- python311Packages.google-cloud-websecurityscanner
- python311Packages.google-nest-sdm
- python311Packages.hangups
- python311Packages.ibis-framework
- python311Packages.kubernetes
- python311Packages.labelbox
- python311Packages.mitmproxy
- python311Packages.oauthenticator
- python311Packages.onnx
- python311Packages.onnxconverter-common
- python311Packages.opencensus
- python311Packages.openshift
- python311Packages.ortools
- python311Packages.paranoid-crypto
- python311Packages.parsedmarc
- python311Packages.pathy
- python311Packages.proto-plus
- python311Packages.pyatv
- python311Packages.pydrive2
- python311Packages.sagemaker
- python311Packages.skl2onnx
- python311Packages.smart-open
- python311Packages.sqlglot
- python311Packages.transformers
- python311Packages.trezor
- python311Packages.trezor_agent
- python311Packages.web3
- python311Packages.weboob
- python311Packages.woob

  52 packages built:

- python311Packages.PyChromecast
- python311Packages.aioesphomeapi
- python311Packages.biliass
- python311Packages.bitbox02
- python311Packages.chainer
- python311Packages.consonance
- python311Packages.devolo-plc-api
- python311Packages.google-auth
- python311Packages.google-auth-httplib2
- python311Packages.google-auth-oauthlib
- python311Packages.google-cloud-audit-log
- python311Packages.google-cloud-testutils
- python311Packages.google-resumable-media
- python311Packages.googleapis-common-protos
- python311Packages.gpapi
- python311Packages.gplaycli
- python311Packages.grpc-google-iam-v1
- python311Packages.grpcio
- python311Packages.grpcio-gcp
- python311Packages.grpcio-status
- python311Packages.grpcio-tools
- python311Packages.grpclib
- python311Packages.gspread
- python311Packages.gtfs-realtime-bindings
- python311Packages.hwi
- python311Packages.keepkey
- python311Packages.keepkey_agent
- python311Packages.keyrings-google-artifactregistry-auth
- python311Packages.ledger_agent
- python311Packages.ledgerblue
- python311Packages.ledgerwallet
- python311Packages.matlink-gpapi
- python311Packages.meshtastic
- python311Packages.mlflow
- python311Packages.mypy-protobuf
- python311Packages.mysql-connector
- python311Packages.protobuf
- python311Packages.protobuf3
- python311Packages.protobuf3-to-dict
- python311Packages.pulumi
- python311Packages.pulumi-aws
- python311Packages.push-receiver
- python311Packages.pycomfoconnect
- python311Packages.pymumble
- python311Packages.python-axolotl
- python311Packages.pytransportnswv2
- python311Packages.s2clientprotocol
- python311Packages.skein
- python311Packages.snakebite
- python311Packages.tensorboard-plugin-profile
- python311Packages.tensorflow-metadata
- python311Packages.yowsup

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
