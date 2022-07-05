From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mypy:_0.941_=E2=86=92_0.961?=
Date: Tue, 05 Jul 2022 22:22:28 +0000
Message-ID: <179842.c1175559459@nixpkgs.nixlore.dev>
In-Reply-To: <179842@nixpkgs.nixlore.dev>
References: <179842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179842#issuecomment-1175559459
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179842` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- apache-airflow
- home-assistant-component-tests.bsblan
- python310Packages.apache-airflow
- python310Packages.tvdb_api
- python39Packages.apache-airflow
- python39Packages.tvdb_api
- truvari
- tvnamer

  30 packages failed to build:

- barman
- cura
- portmod
- prospector
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python310Packages.baselines
- python310Packages.gradient
- python310Packages.ibis-framework
- python310Packages.jupytext
- python310Packages.numpy-stl
- python310Packages.progressbar2
- python310Packages.pylint-django
- python310Packages.python-utils
- python310Packages.scancode-toolkit
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.baselines
- python39Packages.gradient
- python39Packages.ibis-framework
- python39Packages.jupytext
- python39Packages.numpy-stl
- python39Packages.progressbar2
- python39Packages.pylint-django
- python39Packages.pysychonaut
- python39Packages.python-utils
- python39Packages.requests-cache
- python39Packages.scancode-toolkit

  138 packages built:

- anime-downloader
- autosuspend
- azure-cli
- chia
- cmake-format
- coconut (python310Packages.coconut)
- conan
- cryptop
- cve-bin-tool
- flitter
- home-assistant-component-tests.plugwise
- home-assistant-component-tests.sia
- json-schema-for-humans (python310Packages.json-schema-for-humans)
- mnamer
- mypy (python310Packages.mypy)
- nix-pin
- openai (python310Packages.openai)
- paperless-ngx
- pokete
- pwndbg
- pylint (python310Packages.pylint)
- python310Packages.aiokef
- python310Packages.algebraic-data-types
- python310Packages.applicationinsights
- python310Packages.avro-python3
- python310Packages.azure-identity
- python310Packages.bsblan
- python310Packages.cattrs
- python310Packages.concurrent-log-handler
- python310Packages.dataclasses-json
- python310Packages.diff-cover
- python310Packages.diofant
- python310Packages.dragonfly
- python310Packages.duckdb
- python310Packages.duckdb-engine
- python310Packages.fingerprints
- python310Packages.flake8-import-order
- python310Packages.globus-sdk
- python310Packages.ics
- python310Packages.immutables
- python310Packages.isort
- python310Packages.msal-extensions
- python310Packages.mypy-boto3-builder
- python310Packages.pandas-stubs
- python310Packages.parsedmarc
- python310Packages.pixelmatch
- python310Packages.plugwise
- python310Packages.portalocker
- python310Packages.pylama
- python310Packages.pylint-celery
- python310Packages.pylint-flask
- python310Packages.pylint-plugin-utils
- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pylsp-mypy
- python310Packages.pynamodb
- python310Packages.pynput
- python310Packages.pysiaalarm
- python310Packages.pysychonaut
- python310Packages.pytest-isort
- python310Packages.pytest-mypy
- python310Packages.pytest-mypy-plugins
- python310Packages.pytest-pylint
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- python310Packages.requests-cache
- python310Packages.setuptools-lint
- spyder (python310Packages.spyder)
- python310Packages.spyse-python
- python310Packages.statmake
- python310Packages.tatsu
- python310Packages.typed-settings
- python310Packages.typical
- python310Packages.zimports
- python39Packages.aiokef
- python39Packages.algebraic-data-types
- python39Packages.applicationinsights
- python39Packages.avro-python3
- python39Packages.azure-identity
- python39Packages.bsblan
- python39Packages.cattrs
- python39Packages.coconut
- python39Packages.concurrent-log-handler
- python39Packages.dataclasses-json
- python39Packages.diff-cover
- python39Packages.diofant
- python39Packages.dragonfly
- python39Packages.duckdb
- python39Packages.duckdb-engine
- python39Packages.fingerprints
- python39Packages.flake8-import-order
- python39Packages.globus-sdk
- python39Packages.immutables
- python39Packages.isort
- python39Packages.json-schema-for-humans
- python39Packages.msal-extensions
- python39Packages.mypy
- python39Packages.openai
- python39Packages.pandas-stubs
- python39Packages.parsedmarc
- python39Packages.pixelmatch
- python39Packages.plugwise
- python39Packages.portalocker
- python39Packages.pylama
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-flask
- python39Packages.pylint-plugin-utils
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.pynamodb
- python39Packages.pynput
- python39Packages.pysiaalarm
- python39Packages.pytest-isort
- python39Packages.pytest-mypy
- python39Packages.pytest-mypy-plugins
- python39Packages.pytest-pylint
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.setuptools-lint
- python39Packages.spyder
- python39Packages.statmake
- python39Packages.typed-settings
- python39Packages.zimports
- qtile
- remarkable-mouse
- sqlfluff
- sublime-music
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- thonny
- todoman
- topydo
- ulauncher
- zfs-replicate
