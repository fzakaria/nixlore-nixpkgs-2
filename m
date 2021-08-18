From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ujson: 4.0.2 -> 4.1.0
Date: Wed, 18 Aug 2021 19:36:36 +0000
Message-ID: <134641.c901377560@nixpkgs.nixlore.dev>
In-Reply-To: <134641@nixpkgs.nixlore.dev>
References: <134641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134641#issuecomment-901377560
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134641` at eabe945c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/3c3eda180acf98d16e10b76e5711127a>
- python38Packages.gcsfs <https://gist.github.com/c184e32970c8a2da72087959cd6a0c32>
- python38Packages.pymatgen-lammps <https://gist.github.com/c36528b94439e96c7b08e3b44f23d16f>
- python38Packages.spacy <https://gist.github.com/b9c9a7892118a67f8a2885363761ee57>
- python38Packages.textacy <https://gist.github.com/dcd6967ae91b755f8742dda945650290>
- python38Packages.tvdb_api <https://gist.github.com/ecdc410ad9b43ada25a74cd1092c081b>
- python39Packages.apache-airflow <https://gist.github.com/b21abf7ce3ac66a4847c56710be87acd>
- python39Packages.gcsfs <https://gist.github.com/b4bbc30cce5d5c450117d7d29b94eb15>
- python39Packages.pymatgen-lammps <https://gist.github.com/546d7692c9d7ef1cad0ee7122a0d8f6f>
- python39Packages.spacy <https://gist.github.com/c3777a504d81c6c38e4bb17bfe8ad79c>
- python39Packages.textacy <https://gist.github.com/7bb9065eb14c0c4c922219585b0ad413>
- python39Packages.tvdb_api <https://gist.github.com/92e945dd67fb75ff5d4c8c9992e4a37b>
- theharvester <https://gist.github.com/6595d502f47855ae5c5500fa2bc4a4b6>

  7 packages skipped due to time constraints:

- apache-airflow
- cq-editor
- home-assistant
- python38Packages.spacy-transformers
- python38Packages.sumo
- python39Packages.spacy-transformers
- python39Packages.sumo

  102 packages built successfully:

- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- cryptop
- dyndnsc
- gnome-keysign
- grab-site
- magic-wormhole (python39Packages.magic-wormhole)
- mnamer
- nimbo
- python38Packages.autobahn
- python38Packages.bsblan
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.castepxbin
- python38Packages.cattrs
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.dependency-injector
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.json-logging
- python38Packages.labgrid
- python38Packages.magic-wormhole
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.monty
- python38Packages.osmpythontools
- python38Packages.pydantic
- python38Packages.pyflunearyou
- python38Packages.pyls-black
- python38Packages.pyls-flake8
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.pylsp-mypy
- python38Packages.pymatgen
- python38Packages.pysychonaut
- python38Packages.pytest-sanic
- python38Packages.python-binance
- python38Packages.python-jsonrpc-server
- python38Packages.python-language-server
- python38Packages.python-lsp-black
- python38Packages.python-lsp-jsonrpc
- python38Packages.python-lsp-server
- python38Packages.qcelemental
- python38Packages.qcengine
- python38Packages.requests-cache
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.slowapi
- python38Packages.spyder
- python38Packages.thinc
- python38Packages.ujson
- python38Packages.xbox-webapi
- python39Packages.autobahn
- python39Packages.bsblan
- python39Packages.castepxbin
- python39Packages.cattrs
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.dependency-injector
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.fastapi
- python39Packages.hypothesis-auto
- python39Packages.json-logging
- python39Packages.labgrid
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.monty
- python39Packages.osmpythontools
- python39Packages.pydantic
- python39Packages.pyflunearyou
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.pymatgen
- python39Packages.pysychonaut
- python39Packages.pytest-sanic
- python39Packages.python-binance
- python39Packages.python-jsonrpc-server
- python39Packages.python-lsp-black
- python39Packages.python-lsp-jsonrpc
- python39Packages.python-lsp-server
- python39Packages.qcelemental
- python39Packages.qcengine
- python39Packages.requests-cache
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.slowapi
- python39Packages.thinc
- python39Packages.ujson
- python39Packages.xbox-webapi
- tahoe-lafs
- tvnamer

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ujson/default.nix:34:5:
```
   |
34 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
