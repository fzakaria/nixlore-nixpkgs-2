From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.5 -> 13.6
Date: Wed, 09 Jun 2021 04:03:19 +0000
Message-ID: <126258.c857354198@nixpkgs.nixlore.dev>
In-Reply-To: <126258@nixpkgs.nixlore.dev>
References: <126258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126258#issuecomment-857354198
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126258` at 36048062 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda

  35 packages failed to build:

- mirage-im <https://gist.github.com/5be3e3a88e1125d13b00ee0b38b6dcd4>
- python38Packages.angr <https://gist.github.com/533545564a1fe857956cec62285caffa>
- python38Packages.angrop <https://gist.github.com/3ac465465a4b0a618ca19163df708c7a>
- python38Packages.cirq <https://gist.github.com/79581e37b8953c781d8a1574c03d65cf>
- python38Packages.cirq-google <https://gist.github.com/e20650f3e9dfdbbbf991572c3ed8e467>
- python39Packages.angr <https://gist.github.com/3756e1a94c1dd686803201dfd90f66a4>
- python39Packages.angrop <https://gist.github.com/a03ca7f3dd68171fa36f21f2429f8fb4>
- python39Packages.cirq-google <https://gist.github.com/59627028ae636eb720398907898b613f>
- python39Packages.google-cloud-asset <https://gist.github.com/981bbaac2d57a00a30a6ced9e89c3170>
- python39Packages.google-cloud-automl <https://gist.github.com/b6ab3b524cbca91a7d89febc433c4eb3>
- python39Packages.google-cloud-bigquery <https://gist.github.com/c4865d67ba51212070c084b934d53e77>
- python39Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/d762e155a9edb813240f9556b47e26f8>
- python39Packages.google-cloud-container <https://gist.github.com/23467e93ff9116c9ca091c50180160a1>
- python39Packages.google-cloud-dataproc <https://gist.github.com/8b0babc31f98ea12757dc47bd47434d9>
- python39Packages.google-cloud-datastore <https://gist.github.com/4d1859b62f82107aa9fc6f37823fe237>
- python39Packages.google-cloud-dlp <https://gist.github.com/49167cd425ff1d3d782e9b44b05c4d43>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/694388b792dad494bc4022fcd7ea73a0>
- python39Packages.google-cloud-iam <https://gist.github.com/a79e838425795a4401bfa017b2e620a9>
- python39Packages.google-cloud-iot <https://gist.github.com/e967210eef55b057204f8650488cd962>
- python39Packages.google-cloud-kms <https://gist.github.com/fef2f6a10c5d5969b69ec03254e73322>
- python39Packages.google-cloud-language <https://gist.github.com/17e9c562c91529348044e8e07a904672>
- python39Packages.google-cloud-monitoring <https://gist.github.com/e1e88cd5503c013bac34642523e90877>
- python39Packages.google-cloud-os-config <https://gist.github.com/e738738ab0ec4a7bf2d689a43d8757d2>
- python39Packages.google-cloud-pubsub <https://gist.github.com/1e79db437358a693c9ef49a1c44fbec3>
- python39Packages.google-cloud-redis <https://gist.github.com/c89de36f6aaa0179a4e0f2419ba17b6e>
- python39Packages.google-cloud-secret-manager <https://gist.github.com/f6e668b25638e3ad6ae62e38cf23de64>
- python39Packages.google-cloud-securitycenter <https://gist.github.com/bef63543212f70704f98fd3b16f2a474>
- python39Packages.google-cloud-spanner <https://gist.github.com/cbf527b12cfc90fd852e941e5c2bdf88>
- python39Packages.google-cloud-speech <https://gist.github.com/7d042ebf30b40b22165088bf6f0a6322>
- python39Packages.google-cloud-storage <https://gist.github.com/6e66c2d9a673b64b9a9fee928acb9685>
- python39Packages.google-cloud-tasks <https://gist.github.com/488a1cc93f452d3ed42035a5e70d958c>
- python39Packages.google-cloud-texttospeech <https://gist.github.com/efe8bbf5cb5d963964d4e4b2fa1464b3>
- python39Packages.google-cloud-translate <https://gist.github.com/9f6d7484037cb62ba7d6af70d440a355>
- python39Packages.google-cloud-vision <https://gist.github.com/1521089b2434d5029c98d4def63e612b>
- python39Packages.google-cloud-websecurityscanner <https://gist.github.com/cad05dfc205d85e8304dbcb38f024241>

  55 packages skipped due to time constraints:

- home-assistant
- kmymoney
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- ...

  132 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- ledger2beancount
- lieer
- matrix-commander
- mopidy-podcast
- mopidy-youtube
- opsdroid
- pantalaimon
- patroni
- python38Packages.beancount_docverif
- python38Packages.cachetools
- python38Packages.carbon
- python38Packages.chirpstack-api
- python38Packages.claripy
- python38Packages.coapthon3
- python38Packages.drivelib
- python38Packages.gcsfs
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
- python38Packages.gspread
- python38Packages.kubernetes
- python38Packages.locationsharinglib
- python38Packages.matrix-nio
- python38Packages.oauthenticator
- python38Packages.openshift
- python38Packages.pathy
- python38Packages.premailer
- python38Packages.py-air-control
- python38Packages.py-air-control-exporter
- python38Packages.pydrive
- python38Packages.pysmappee
- python38Packages.python-telegram-bot
- python38Packages.uproot3
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.cachetools
- python39Packages.carbon
- python39Packages.chirpstack-api
- python39Packages.claripy
- python39Packages.coapthon3
- python39Packages.drivelib
- python39Packages.gcsfs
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
- python39Packages.gspread
- python39Packages.kubernetes
- python39Packages.locationsharinglib
- python39Packages.matrix-nio
- python39Packages.oauthenticator
- python39Packages.openshift
- python39Packages.premailer
- python39Packages.py-air-control
- python39Packages.py-air-control-exporter
- python39Packages.pydrive
- python39Packages.pysmappee
- python39Packages.python-telegram-bot
- python39Packages.uproot3
- python39Packages.weboob
- python39Packages.woob
- s3ql
- wal_e
- weechatScripts.weechat-matrix

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/python-telegram-bot/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126258` at 36048062 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages failed to build:

- mirage-im <https://gist.github.com/ba799ee418b1dbcb058779001d281ffc>
- python39Packages.google-cloud-asset <https://gist.github.com/0048284bf983343a11926c406774cb4a>
- python39Packages.google-cloud-automl <https://gist.github.com/cf03e5b0dc4152829be9d2c61b51c262>
- python39Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/c924f82234366939692492c12cf584d8>
- python39Packages.google-cloud-container <https://gist.github.com/7137a706bf76e1f931388e919faa0606>
- python39Packages.google-cloud-dataproc <https://gist.github.com/5dffae48cc5337c6e893e95221a861dd>
- python39Packages.google-cloud-datastore <https://gist.github.com/e489a0aa57276d23b27f1fb95c4aba00>
- python39Packages.google-cloud-dlp <https://gist.github.com/d9980f3fa759260eb59fa4407218be88>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/ad1ebf0ce6a0f10be65b3a7b4460062c>
- python39Packages.google-cloud-iam <https://gist.github.com/c31d71b85b48451ba14d25061b46c8cb>
- python39Packages.google-cloud-iot <https://gist.github.com/d68856e9f61db556a21731b5b76a6bc7>
- python39Packages.google-cloud-kms <https://gist.github.com/d12effcf25d0d97fac1d17141d8eaa7f>
- python39Packages.google-cloud-language <https://gist.github.com/6713e28747b5dfeb572f7887d5bcaf27>
- python39Packages.google-cloud-monitoring <https://gist.github.com/c08fa6b7402127f1fe6ebe93d583bec0>
- python39Packages.google-cloud-os-config <https://gist.github.com/85647f5526bcf9f0d60733efb3e0aecd>
- python39Packages.google-cloud-pubsub <https://gist.github.com/849de269f9abb91b2798233d3ace2c22>
- python39Packages.google-cloud-redis <https://gist.github.com/5414f82292a07a2744bed747ca2e4a73>
- python39Packages.google-cloud-secret-manager <https://gist.github.com/b9973c8f879316a0c86c61fa2bf2a477>
- python39Packages.google-cloud-securitycenter <https://gist.github.com/f9fdd13cae7258e3d11c802f8edbdb8a>
- python39Packages.google-cloud-spanner <https://gist.github.com/a073e0a6781f4c48510e9f1bc01d8078>
- python39Packages.google-cloud-speech <https://gist.github.com/f224ab497dff044a0ad84ddcc464c39c>
- python39Packages.google-cloud-storage <https://gist.github.com/eb75c6f62b8a6c78bd510fc37df0d530>
- python39Packages.google-cloud-tasks <https://gist.github.com/5db4eacba0e558635778dc1d454bf908>
- python39Packages.google-cloud-texttospeech <https://gist.github.com/50a31f68b1b66efad6c3568713e15db8>
- python39Packages.google-cloud-translate <https://gist.github.com/23296674f5b60a2831ca1435eaf2856a>
- python39Packages.google-cloud-vision <https://gist.github.com/1994077bf022a56cdf329afcd6054cbb>
- python39Packages.google-cloud-websecurityscanner <https://gist.github.com/3f182d6d2eecaf8a95d9d1c15a699b8b>

  66 packages skipped due to time constraints:

- gpt2tc
- home-assistant
- kmymoney
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.google-cloud-bigquery
- python38Packages.graph_nets
- python38Packages.ignite
- ...

  140 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- fava
- gcalcli
- git-annex-remote-googledrive
- ledger2beancount
- lieer
- matrix-commander
- mopidy-podcast
- mopidy-youtube
- opsdroid
- pantalaimon
- patroni
- python38Packages.angr
- python38Packages.angrop
- python38Packages.beancount_docverif
- python38Packages.cachetools
- python38Packages.carbon
- python38Packages.chirpstack-api
- python38Packages.cirq
- python38Packages.cirq-google
- python38Packages.claripy
- python38Packages.coapthon3
- python38Packages.drivelib
- python38Packages.gcsfs
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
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
- python38Packages.gspread
- python38Packages.kubernetes
- python38Packages.locationsharinglib
- python38Packages.matrix-nio
- python38Packages.oauthenticator
- python38Packages.openshift
- python38Packages.pathy
- python38Packages.premailer
- python38Packages.py-air-control
- python38Packages.py-air-control-exporter
- python38Packages.pydrive
- python38Packages.pysmappee
- python38Packages.python-telegram-bot
- python38Packages.spacy
- python38Packages.textacy
- python38Packages.uproot3
- python38Packages.weboob
- python38Packages.woob
- python39Packages.angr
- python39Packages.angrop
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.cachetools
- python39Packages.carbon
- python39Packages.chirpstack-api
- python39Packages.cirq
- python39Packages.cirq-google
- python39Packages.claripy
- python39Packages.coapthon3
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
- python39Packages.gspread
- python39Packages.kubernetes
- python39Packages.locationsharinglib
- python39Packages.matrix-nio
- python39Packages.oauthenticator
- python39Packages.openshift
- python39Packages.premailer
- python39Packages.py-air-control
- python39Packages.py-air-control-exporter
- python39Packages.pydrive
- python39Packages.pysmappee
- python39Packages.python-telegram-bot
- python39Packages.uproot3
- python39Packages.weboob
- python39Packages.woob
- s3ql
- wal_e
- weechatScripts.weechat-matrix

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/python-telegram-bot/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
