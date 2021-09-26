From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ujson: 4.1.0 -> 4.2.0
Date: Sun, 26 Sep 2021 11:45:34 +0000
Message-ID: <139519.c927291407@nixpkgs.nixlore.dev>
In-Reply-To: <139519@nixpkgs.nixlore.dev>
References: <139519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139519#issuecomment-927291407
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139519` at b450caf1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages failed to build:

- buildbot <https://gist.github.com/a4cdabec860869d4f6327b6d56a00968> (python39Packages.buildbot)
- buildbot-full <https://gist.github.com/7cc933f8aa40e96fe8a3848cd647b2d9> (python39Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/9f7497b945ac061472d5b30d33f4394c> (python39Packages.buildbot-ui)
- paperless-ng <https://gist.github.com/bd0e858ad51d6e03bdacd2d81303f23c>
- python38Packages.apache-airflow <https://gist.github.com/d010385bcefefdf2bb5dc51e7a78ed53>
- python38Packages.buildbot <https://gist.github.com/d8a4aecae9e1a1bb969d7b44f87c7030>
- python38Packages.buildbot-full <https://gist.github.com/0e17a6ca0c86615830f192d09d46b757>
- python38Packages.buildbot-ui <https://gist.github.com/115389c32f846186ee8a025699755824>
- python38Packages.pyls-black <https://gist.github.com/1044aeb8525fb1934dfdfc4499529fc2>
- python38Packages.pyls-mypy <https://gist.github.com/29331b737df5cfa15368f843d173fda4>
- python38Packages.pymatgen-lammps <https://gist.github.com/ee97f05e2365087263c17d1d790f7478>
- python38Packages.python-language-server <https://gist.github.com/bc83c2f1fadd96006e21ba525ff6da5e>
- python38Packages.spacy <https://gist.github.com/de374b9befc7a7acd553d3afce843a5c>
- python38Packages.spyder <https://gist.github.com/60cad84045884be66cebe233bf60da5c>
- python38Packages.textacy <https://gist.github.com/5b65ed24dbf090697236e386a644c9db>
- python38Packages.tvdb_api <https://gist.github.com/512f9702c54a09ecdf0dcb4d16c22885>
- python39Packages.apache-airflow <https://gist.github.com/8e9be3aaafb4c8e7f0142abaa8017168>
- python39Packages.pymatgen-lammps <https://gist.github.com/890673a47f9707275043f594581a7101>
- python39Packages.spacy <https://gist.github.com/ab2423df39e1d4c231ad259330b36227>
- python39Packages.spacy-transformers <https://gist.github.com/34b3b86b0c9508842b5ae7cad740a825>
- python39Packages.textacy <https://gist.github.com/7a25203ac021e4eb5d9fc367a42f1cee>
- python39Packages.tvdb_api <https://gist.github.com/55fe56d864e0c6f37006f51ab7b44a63>

  6 packages skipped due to time constraints:

- apache-airflow
- cq-editor
- home-assistant
- python38Packages.spacy-transformers
- python38Packages.sumo
- python39Packages.sumo

  95 packages built successfully:

- cryptop
- dyndnsc
- gnome-keysign
- grab-site
- magic-wormhole (python39Packages.magic-wormhole)
- mnamer
- nimbo
- python38Packages.autobahn
- python38Packages.bsblan
- python38Packages.castepxbin
- python38Packages.cattrs
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.dependency-injector
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.gcsfs
- python38Packages.hypothesis-auto
- python38Packages.json-logging
- python38Packages.labgrid
- python38Packages.magic-wormhole
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.monty
- python38Packages.osmpythontools
- python38Packages.pydantic
- python38Packages.pyflunearyou
- python38Packages.pyls-flake8
- python38Packages.pyls-isort
- python38Packages.pyls-spyder
- python38Packages.pylsp-mypy
- python38Packages.pymatgen
- python38Packages.pysychonaut
- python38Packages.pytest-sanic
- python38Packages.python-binance
- python38Packages.python-jsonrpc-server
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
- python39Packages.gcsfs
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
- theharvester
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
