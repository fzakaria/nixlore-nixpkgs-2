From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python3Packages.google-*: upgrades
Date: Mon, 05 Apr 2021 05:06:20 +0000
Message-ID: <118542.c813185160@nixpkgs.nixlore.dev>
In-Reply-To: <118542@nixpkgs.nixlore.dev>
References: <118542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118542#issuecomment-813185160
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118542` at bcae09bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python38Packages.tensorflow-probability
- python39Packages.dm-sonnet
- ...

  32 packages failed to build:

- dvc-with-remotes <https://gist.github.com/434c7c02d68c60b52ea62c26d0afd927>
- python38Packages.beancount_docverif <https://gist.github.com/1f4be96bd4733bc43b86197914cf7ad8>
- python38Packages.google-cloud-asset <https://gist.github.com/389da75a988880326638d3f1d616d4fa>
- python38Packages.google-cloud-automl <https://gist.github.com/d223756b6f9ed203719b74895e7302f5>
- python38Packages.google-cloud-bigquery <https://gist.github.com/dbe60fbdf29d70b725bc30626079ce7c>
- python38Packages.google-cloud-datastore <https://gist.github.com/5f8faa5f43251f077e764b14bd8d3efe>
- python38Packages.google-cloud-dlp <https://gist.github.com/37111fdf577b0485375b7ec2a81811bf>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/b79da6bfe6cfeb0a161032e71599a84b>
- python38Packages.google-cloud-firestore <https://gist.github.com/5baf9e2497ba2b62ef9e12bc3a85b22b>
- python38Packages.google-cloud-logging <https://gist.github.com/dfec4ad3a8766abb85c339f6dba68a4f>
- python38Packages.google-cloud-monitoring <https://gist.github.com/97ef0bb15fc9b032cf76351d6a499a7d>
- python38Packages.google-cloud-org-policy <https://gist.github.com/0b2291ce71659911bfd43837af624d34>
- python38Packages.google-cloud-pubsub <https://gist.github.com/4d3191f94592a72911c68abf7435fbc1>
- python38Packages.google-cloud-spanner <https://gist.github.com/8765bbc530e33f812515195ae6b97c3a>
- python38Packages.google-cloud-storage <https://gist.github.com/0a7b02b5a9a516aa46e7f163d460ad98>
- python38Packages.google-cloud-testutils <https://gist.github.com/d67a59d9c9a2c8cc3b336e37eb45656f>
- python38Packages.google-cloud-trace <https://gist.github.com/6e3008ff6bee9ff8f960d0904a76aa85>
- python38Packages.google-cloud-translate <https://gist.github.com/c4aba8253021bcdf00966821ad944812>
- python38Packages.google-cloud-videointelligence <https://gist.github.com/f2a481923c2e23255deab079077c0af5>
- python38Packages.google-cloud-vision <https://gist.github.com/c7da3079528e0d8cd209dddfe9dbfc2d>
- python38Packages.google-cloud-websecurityscanner <https://gist.github.com/bd089ce115c3f84ac6c225aa4df58905>
- python38Packages.google-resumable-media <https://gist.github.com/78a5e0150b6e0d6e8320b7db830897c7>
- python39Packages.beancount_docverif <https://gist.github.com/c4860f1122c7f74d77c94caf1e835165>
- python39Packages.google-cloud-firestore <https://gist.github.com/0b783c6a8b229e0b90ffd50d20113a4d>
- python39Packages.google-cloud-logging <https://gist.github.com/0473e1ba6463764a5172d3404bbe8470>
- python39Packages.google-cloud-org-policy <https://gist.github.com/792aa4e7eb76b71d740cc0c96e2863a8>
- python39Packages.google-cloud-testutils <https://gist.github.com/b37ba5a07c8ed5546e0a147f2522db5c>
- python39Packages.google-cloud-trace <https://gist.github.com/54884f5b660d00355b753dec7b764fcb>
- python39Packages.google-cloud-videointelligence <https://gist.github.com/8bc3ba2dad3b4a4731ceb0247ac0f290>
- python39Packages.google-resumable-media <https://gist.github.com/f5d13cd4d5deafc28bfb63a89bf4e6e6>
- s3ql <https://gist.github.com/2650a3e3b20b6a6319d29ff4d1aba3ba>
- wal_e <https://gist.github.com/8c7bc6d8aee9ebaeee61426a29f0f4da>

  43 packages skipped due to time constraints:

- python38Packages.baselines
- python38Packages.edward
- python38Packages.ignite
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pytorchWithCuda
- python38Packages.pywick
- ...

  75 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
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
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-resource-manager
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.gspread
- python38Packages.kubernetes
- python38Packages.labelbox
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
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
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.gspread
- python39Packages.kubernetes
- python39Packages.labelbox
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob

  9 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:4:3:
```
  |
4 | , pythonOlder
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/google-auth-httplib2/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-api-core/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-org-policy/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core }:
  |                                       ^
```
- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/google-auth/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-translate/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `webapp2`.
Near pkgs/development/python-modules/google-cloud-logging/default.nix:13:3:
```
   |
13 | , webapp2
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118542` at bcae09bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pytorchWithCuda
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- ...

  32 packages failed to build:

- dvc-with-remotes <https://gist.github.com/40bfb618f5aeb4e229b3fd9b53103b00>
- python38Packages.beancount_docverif <https://gist.github.com/925dde6b48315f87d34779044f569544>
- python38Packages.cirq <https://gist.github.com/a7c33ecff168f58069599304e0237df0>
- python38Packages.google-cloud-asset <https://gist.github.com/6e27185898919550f6e779ffcdf16656>
- python38Packages.google-cloud-automl <https://gist.github.com/7844ba5a69f13583ba352c88d352962f>
- python38Packages.google-cloud-bigquery <https://gist.github.com/a9ea80e774b3b236a42497ccf51d00c6>
- python38Packages.google-cloud-datastore <https://gist.github.com/4b33b34379907cc8c703a451617efe5b>
- python38Packages.google-cloud-dlp <https://gist.github.com/9128cac822b9bd32bf85c327629757c1>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/861c51d7802eb89fd545f5678e8da215>
- python38Packages.google-cloud-firestore <https://gist.github.com/d8cd5785da84d8cb0a7bcb4b0a564d53>
- python38Packages.google-cloud-logging <https://gist.github.com/0008c17dd0b8472f2ab34757ceb378ea>
- python38Packages.google-cloud-monitoring <https://gist.github.com/0fb5b6b2620f7cb9021d439bec030ccb>
- python38Packages.google-cloud-org-policy <https://gist.github.com/d0eb8a39c8bdaa6533e8b3cd13ba4771>
- python38Packages.google-cloud-pubsub <https://gist.github.com/d5efc9f752556ada50ba214bf28d0200>
- python38Packages.google-cloud-spanner <https://gist.github.com/06f4074ec1262035494500fdac6d672b>
- python38Packages.google-cloud-storage <https://gist.github.com/70fa981fa03b0b9dabe44d7e8e08d866>
- python38Packages.google-cloud-testutils <https://gist.github.com/3f3df1342dd7972e1e7712b0e11e40a5>
- python38Packages.google-cloud-trace <https://gist.github.com/9f9335368290baddf925da08764497e8>
- python38Packages.google-cloud-translate <https://gist.github.com/7b02ae8459e44e48d84e63d96d7651b6>
- python38Packages.google-cloud-videointelligence <https://gist.github.com/54f3b5893da69b76390d6738dcfb0289>
- python38Packages.google-resumable-media <https://gist.github.com/085d928a6b67809f40ad881a6d54d84a>
- python39Packages.beancount_docverif <https://gist.github.com/0f88920cbd3086dfa26f1b7e6b59b4f6>
- python39Packages.cirq <https://gist.github.com/6fecec55dc649a482a192ead09386f7c>
- python39Packages.google-cloud-firestore <https://gist.github.com/d92943923fb551812b4be33497d1e574>
- python39Packages.google-cloud-logging <https://gist.github.com/6b4082615db2dd80a3e4b405c7b99f66>
- python39Packages.google-cloud-org-policy <https://gist.github.com/17637d91c0c2b67792fc3f7efcd0919f>
- python39Packages.google-cloud-testutils <https://gist.github.com/df690a7fcec14661e6e00b3310848fc6>
- python39Packages.google-cloud-trace <https://gist.github.com/d9831407b2d2f47eaa32575b7673d476>
- python39Packages.google-cloud-videointelligence <https://gist.github.com/3fa7a6a2ef8332d03b764adff0d62aaf>
- python39Packages.google-resumable-media <https://gist.github.com/847637e6d8f361e839f22a1aa2eda988>
- s3ql <https://gist.github.com/b3fc1e982983f9a76b99d4e21be956b6>
- wal_e <https://gist.github.com/c25b63cd7d602df97a6d0ce05027beb3>

  39 packages skipped due to time constraints:

- python38Packages.baselines
- python38Packages.edward
- python38Packages.labelbox
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pywick
- python38Packages.rising
- ...

  73 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- git-annex-remote-googledrive
- kmymoney
- ledger2beancount
- lieer
- lndmanage
- patroni
- python38Packages.chirpstack-api
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-core
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-dns
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-resource-manager
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.googleapis-common-protos
- python38Packages.grpc_google_iam_v1
- python38Packages.gspread
- python38Packages.kubernetes
- python38Packages.oauthenticator
- python38Packages.proto-plus
- python38Packages.pydrive
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.chirpstack-api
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
- python39Packages.google-cloud-resource-manager
- python39Packages.google-cloud-runtimeconfig
- python39Packages.googleapis-common-protos
- python39Packages.grpc_google_iam_v1
- python39Packages.gspread
- python39Packages.kubernetes
- python39Packages.oauthenticator
- python39Packages.proto-plus
- python39Packages.pydrive
- python39Packages.weboob

  9 suggestions:

- warning: unused-argument

Unused argument: `webapp2`.
Near pkgs/development/python-modules/google-cloud-logging/default.nix:13:3:
```
   |
13 | , webapp2
   |   ^
```
- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/google-auth-httplib2/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:4:3:
```
  |
4 | , pythonOlder
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/google-cloud-core/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-translate/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/google-auth/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-org-policy/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core }:
  |                                       ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-api-core/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
