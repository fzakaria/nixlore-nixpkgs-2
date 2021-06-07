From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] python3Packages.google-cloud-*: updates
Date: Mon, 07 Jun 2021 01:07:01 +0000
Message-ID: <126015.c855508402@nixpkgs.nixlore.dev>
In-Reply-To: <126015@nixpkgs.nixlore.dev>
References: <126015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126015#issuecomment-855508402
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126015` at 1105ef03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy

  13 packages failed to build:

- home-assistant <https://gist.github.com/cfa7e8f0a167c909d2d9cdc560bf8b51>
- python38Packages.google-cloud-automl <https://gist.github.com/b624c6d4d848f3fc57eff7dfa27c7fdc>
- python38Packages.google-cloud-datastore <https://gist.github.com/214ca709c1e4bad48d1044277864eacc>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/19ca82feecd31a8601b5b1ed8335fb99>
- python38Packages.google-cloud-pubsub <https://gist.github.com/e79e96305e17065daec270e96eddbfc1>
- python38Packages.google-cloud-spanner <https://gist.github.com/8983f1521f68f2b12376776a511aff2c>
- python38Packages.google-cloud-translate <https://gist.github.com/eade142212edde0279c9befdcf74cfd0>
- python39Packages.google-cloud-automl <https://gist.github.com/84d626d66e2ab7ecaeca2e4b6b24ca32>
- python39Packages.google-cloud-datastore <https://gist.github.com/5e9f4ff124336dcc0113749d1833db2e>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/abe3fe21bccd1daae4cb4f22d9f0a3b0>
- python39Packages.google-cloud-pubsub <https://gist.github.com/4e67400f3ce2b863a647f298d41e0b5f>
- python39Packages.google-cloud-spanner <https://gist.github.com/4a99c317899edf564044804f545015af>
- python39Packages.google-cloud-translate <https://gist.github.com/b87cd8d29004aa372bc83bfdf5bbc662>

  78 packages built successfully:

- dvc-with-remotes
- json-schema-for-humans (python38Packages.json-schema-for-humans)
- python38Packages.dataclasses-json
- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-appengine-logging
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigquery-logging
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-firestore
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iam-logging
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-logging
- python38Packages.google-cloud-monitoring
- python38Packages.google-cloud-org-policy
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-runtimeconfig
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-trace
- python38Packages.google-cloud-videointelligence
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.hypothesmith
- python38Packages.libcst
- python38Packages.pathy
- python38Packages.typing-inspect
- python39Packages.dataclasses-json
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-appengine-logging
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigquery-logging
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-dlp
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
- python39Packages.google-cloud-redis
- python39Packages.google-cloud-runtimeconfig
- python39Packages.google-cloud-secret-manager
- python39Packages.google-cloud-securitycenter
- python39Packages.google-cloud-speech
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-tasks
- python39Packages.google-cloud-texttospeech
- python39Packages.google-cloud-trace
- python39Packages.google-cloud-videointelligence
- python39Packages.google-cloud-vision
- python39Packages.google-cloud-websecurityscanner
- python39Packages.hypothesmith
- python39Packages.json-schema-for-humans
- python39Packages.libcst
- python39Packages.typing-inspect
- sublime-music
- wal_e

  10 suggestions:

- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-translate/default.nix:8:3:
```
  |
8 | , grpcio
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-iam/default.nix:5:3:
```
  |
5 | , pythonOlder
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
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-appengine-logging/default.nix:10:3:
```
   |
10 | , pythonOlder
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-bigquery-logging/default.nix:10:3:
```
   |
10 | , pythonOlder
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-iam-logging/default.nix:10:3:
```
   |
10 | , pythonOlder
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-access-context-manager/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core }:
  |                                       ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-org-policy/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core, proto-plus }:
  |                                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/typing-inspect/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-cloud-asset/default.nix:12:3:
```
   |
12 | , pytest
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
