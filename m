From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 21.9b0 -> 21.10b0
Date: Tue, 02 Nov 2021 12:28:41 +0000
Message-ID: <144213.c957450207@nixpkgs.nixlore.dev>
In-Reply-To: <144213@nixpkgs.nixlore.dev>
References: <144213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144213#issuecomment-957450207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 144213` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- bareos
- pepper
- tribler

2 packages blacklisted:

- tests.nixos-functions.nixosTest-test
- tests.trivial

  5 packages failed to build and already failed to build on hydra master:

- cq-editor: log was empty
- python38Packages.google-cloud-error-reporting: log was empty
- python38Packages.pyls-black: log was empty
- python38Packages.spyder: log was empty
- python39Packages.google-cloud-error-reporting: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.google-cloud-datastore: log was empty
- python39Packages.google-cloud-datastore: log was empty

144 packages built:

- black (python39Packages.black)
- black-macchiato (python39Packages.black-macchiato)
- dvc-with-remotes
- errbot
- fava
- flexget
- heisenbridge
- home-assistant
- markdown-anki-decks
- mnemosyne
- noto-fonts-emoji
- python38Packages.WSME
- python38Packages.authcaptureproxy
- python38Packages.backports_functools_lru_cache
- python38Packages.black
- python38Packages.black-macchiato
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.diagrams
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.google-cloud-asset
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-bigquery-datatransfer
- python38Packages.google-cloud-bigtable
- python38Packages.google-cloud-container
- python38Packages.google-cloud-datacatalog
- python38Packages.google-cloud-dataproc
- python38Packages.google-cloud-dlp
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-iot
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-language
- python38Packages.google-cloud-monitoring
- python38Packages.google-cloud-os-config
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-redis
- python38Packages.google-cloud-secret-manager
- python38Packages.google-cloud-securitycenter
- python38Packages.google-cloud-spanner
- python38Packages.google-cloud-speech
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-tasks
- python38Packages.google-cloud-texttospeech
- python38Packages.google-cloud-translate
- python38Packages.google-cloud-vision
- python38Packages.google-cloud-websecurityscanner
- python38Packages.graphql-server-core
- python38Packages.hypothesmith
- python38Packages.irc
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_logging
- python38Packages.jaraco_text
- python38Packages.libcst
- python38Packages.mypy-boto3-builder
- python38Packages.nototools
- python38Packages.papermill
- python38Packages.pathy
- python38Packages.portend
- python38Packages.ptpython
- python38Packages.pyalgotrade
- python38Packages.pylxd
- python38Packages.pytest-black
- python38Packages.python-lsp-black
- python38Packages.scancode-toolkit
- python38Packages.smart-open
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.stumpy
- python38Packages.tempora
- python38Packages.teslajsonpy
- python38Packages.textacy
- python38Packages.typer
- python38Packages.web
- python38Packages.ws4py
- python39Packages.authcaptureproxy
- python39Packages.backports_functools_lru_cache
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.diagrams
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-cloud-asset
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-bigquery-datatransfer
- python39Packages.google-cloud-bigtable
- python39Packages.google-cloud-container
- python39Packages.google-cloud-datacatalog
- python39Packages.google-cloud-dataproc
- python39Packages.google-cloud-dlp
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
- python39Packages.graphql-server-core
- python39Packages.hypothesmith
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.libcst
- python39Packages.mypy-boto3-builder
- python39Packages.nototools
- python39Packages.papermill
- python39Packages.pathy
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.pytest-black
- python39Packages.python-lsp-black
- python39Packages.scancode-toolkit
- python39Packages.smart-open
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.stumpy
- python39Packages.tempora
- python39Packages.teslajsonpy
- python39Packages.textacy
- python39Packages.typer
- python39Packages.web
- python39Packages.ws4py
- sabnzbd
- sambaFull (samba4Full)
- snakemake
- twitter-color-emoji
