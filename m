From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ujson: 4.0.2 -> 4.1.0
Date: Wed, 18 Aug 2021 20:11:28 +0000
Message-ID: <134641.r733308088@nixpkgs.nixlore.dev>
In-Reply-To: <134641@nixpkgs.nixlore.dev>
References: <134641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134641#pullrequestreview-733308088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/134641

11 packages marked as broken and skipped:
python38Packages.pymatgen-lammps python38Packages.spacy python38Packages.spacy-transformers python38Packages.textacy python38Packages.tvdb_api python39Packages.pymatgen-lammps python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy python39Packages.tvdb_api tvnamer

7 packages failed to build:
apache-airflow cq-editor python38Packages.apache-airflow python38Packages.gcsfs python39Packages.apache-airflow python39Packages.gcsfs theharvester

104 packages built:
buildbot buildbot-full buildbot-ui cryptop dyndnsc gnome-keysign grab-site home-assistant magic-wormhole mnamer nimbo python38Packages.autobahn python38Packages.bsblan python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.castepxbin python38Packages.cattrs python38Packages.channels python38Packages.channels-redis python38Packages.daphne python38Packages.dependency-injector python38Packages.entrance python38Packages.entrance-with-router-features python38Packages.fastapi python38Packages.hypothesis-auto python38Packages.json-logging python38Packages.labgrid python38Packages.magic-wormhole python38Packages.magic-wormhole-mailbox-server python38Packages.monty python38Packages.osmpythontools python38Packages.pydantic python38Packages.pyflunearyou python38Packages.pyls-black python38Packages.pyls-flake8 python38Packages.pyls-isort python38Packages.pyls-mypy python38Packages.pyls-spyder python38Packages.pylsp-mypy python38Packages.pymatgen python38Packages.pysychonaut python38Packages.pytest-sanic python38Packages.python-binance python38Packages.python-jsonrpc-server python38Packages.python-language-server python38Packages.python-lsp-black python38Packages.python-lsp-jsonrpc python38Packages.python-lsp-server python38Packages.qcelemental python38Packages.qcengine python38Packages.requests-cache python38Packages.sanic python38Packages.sanic-auth python38Packages.sanic-testing python38Packages.slowapi python38Packages.spyder python38Packages.sumo python38Packages.thinc python38Packages.ujson python38Packages.xbox-webapi python39Packages.autobahn python39Packages.bsblan python39Packages.castepxbin python39Packages.cattrs python39Packages.channels python39Packages.channels-redis python39Packages.daphne python39Packages.dependency-injector python39Packages.entrance python39Packages.entrance-with-router-features python39Packages.fastapi python39Packages.hypothesis-auto python39Packages.json-logging python39Packages.labgrid python39Packages.magic-wormhole-mailbox-server python39Packages.monty python39Packages.osmpythontools python39Packages.pydantic python39Packages.pyflunearyou python39Packages.pyls-flake8 python39Packages.pyls-isort python39Packages.pyls-spyder python39Packages.pylsp-mypy python39Packages.pymatgen python39Packages.pysychonaut python39Packages.pytest-sanic python39Packages.python-binance python39Packages.python-jsonrpc-server python39Packages.python-lsp-black python39Packages.python-lsp-jsonrpc python39Packages.python-lsp-server python39Packages.qcelemental python39Packages.qcengine python39Packages.requests-cache python39Packages.sanic python39Packages.sanic-auth python39Packages.sanic-testing python39Packages.slowapi python39Packages.sumo python39Packages.thinc python39Packages.ujson python39Packages.xbox-webapi tahoe-lafs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
