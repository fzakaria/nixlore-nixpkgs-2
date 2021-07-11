From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.service-identity: 18.1.0 -> 21.1.0
Date: Sun, 11 Jul 2021 00:08:44 +0000
Message-ID: <129886.c877719879@nixpkgs.nixlore.dev>
In-Reply-To: <129886@nixpkgs.nixlore.dev>
References: <129886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129886#issuecomment-877719879
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129886` at da48970e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- buildbot <https://gist.github.com/63d94b71f18194ca5a603339e861a2fb> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/8aa9912ec0a6aafb6791e45714f69c0e> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/241f70d273d0b906b03bfd784a658c4e> (python38Packages.buildbot-ui)
- python38Packages.scrapy <https://gist.github.com/dbcedde5fc12f2659eb3beb2acf6059b>
- python38Packages.scrapy-deltafetch <https://gist.github.com/09c91ac3a71eccd94f6c412f5f649707>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/dda1dafd6c498a647dd992f431cf6c61>
- python38Packages.scrapy-splash <https://gist.github.com/33969153605ad9bbb91eb481358f7358>
- python39Packages.buildbot <https://gist.github.com/703eca2da73bc79abf72298038ba7b2e>
- python39Packages.buildbot-full <https://gist.github.com/6612f306c9840c7b03db65bca3cf39db>
- python39Packages.buildbot-ui <https://gist.github.com/7b24b0a6ef72f36c08b8150834be81cd>
- python39Packages.scrapy <https://gist.github.com/ea5909f8b5a6bf8350ddf0564c605fd6>
- python39Packages.scrapy-deltafetch <https://gist.github.com/336371abbbe3141e23c2ed559bef5299>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/efd34dc011f928a46921383f1dcdb694>
- python39Packages.scrapy-splash <https://gist.github.com/4107997ea52e3703a3f882b1451d9c87>

  1160 packages skipped due to time constraints:

- aiodnsbrute
- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- apache-airflow
- appdaemon
- aws-google-auth
- azure-cli
- backintime (backintime-qt)
- backintime-common
- ...

  70 packages built successfully:

- alot (python38Packages.alot)
- black (python38Packages.black)
- datasette (python38Packages.datasette)
- deluge (deluge-2_x)
- hydrus
- magic-wormhole (python38Packages.magic-wormhole)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.anyio
- python38Packages.backports_functools_lru_cache
- python38Packages.channels
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.daphne
- python38Packages.foolscap
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_text
- python38Packages.ldaptor
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.portend
- python38Packages.pproxy
- python38Packages.pytest-black
- python38Packages.pytest-trio
- python38Packages.service-identity
- python38Packages.tempora
- python38Packages.treq
- python38Packages.trio
- python38Packages.trustme
- python38Packages.txgithub
- python38Packages.txtorcon
- python38Packages.uvicorn
- python38Packages.uvloop
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.alot
- python39Packages.anyio
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.channels
- python39Packages.cheroot
- python39Packages.daphne
- python39Packages.datasette
- python39Packages.foolscap
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.ldaptor
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.portend
- python39Packages.pproxy
- python39Packages.pytest-black
- python39Packages.pytest-trio
- python39Packages.service-identity
- python39Packages.tempora
- python39Packages.treq
- python39Packages.trio
- python39Packages.trustme
- python39Packages.txgithub
- python39Packages.txtorcon
- python39Packages.uvicorn
- python39Packages.uvloop
- syncplay
- tribler

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129886` at da48970e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.textacy
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.streamz

  14 packages failed to build:

- buildbot <https://gist.github.com/5de0aa3b3ff1cbfa98a79d9f80a80306> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/c93e29474676c8b21a4a440d71dc251a> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/25a723644a1e94d4c273a497ab6edd4a> (python38Packages.buildbot-ui)
- python38Packages.scrapy <https://gist.github.com/a38e064f3f2b420fbd0bdca40eb09dbf>
- python38Packages.scrapy-deltafetch <https://gist.github.com/0e20e51b9771ccb629bdbe7c8edc1799>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/5781900e4c9e8c0946286984e7859eb7>
- python38Packages.scrapy-splash <https://gist.github.com/06bbdc63eed74c79ed7ceed8bcce267b>
- python39Packages.buildbot <https://gist.github.com/6c9d09cfc7a664b4fef439b04459c18e>
- python39Packages.buildbot-full <https://gist.github.com/7fe1e651d0255460362e1e34795e17b3>
- python39Packages.buildbot-ui <https://gist.github.com/596c52e68a563a6906c1cadb412d6f0c>
- python39Packages.scrapy <https://gist.github.com/23f5784a2abf4f66c4b693a45f449318>
- python39Packages.scrapy-deltafetch <https://gist.github.com/0d4b22fd613aa927f822261b90545c8e>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/19acb8725a8f74b8ccfe93ea657a8cdf>
- python39Packages.scrapy-splash <https://gist.github.com/01b50853d465d79a1a69afc341c2a643>

  1130 packages skipped due to time constraints:

- aiodnsbrute
- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- apache-airflow
- appdaemon
- aws-google-auth
- azure-cli
- backintime (backintime-qt)
- backintime-common
- ...

  70 packages built successfully:

- alot (python38Packages.alot)
- black (python38Packages.black)
- datasette (python38Packages.datasette)
- deluge (deluge-2_x)
- hydrus
- magic-wormhole (python38Packages.magic-wormhole)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.anyio
- python38Packages.backports_functools_lru_cache
- python38Packages.channels
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.daphne
- python38Packages.foolscap
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_text
- python38Packages.ldaptor
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.portend
- python38Packages.pproxy
- python38Packages.pytest-black
- python38Packages.pytest-trio
- python38Packages.service-identity
- python38Packages.tempora
- python38Packages.treq
- python38Packages.trio
- python38Packages.trustme
- python38Packages.txgithub
- python38Packages.txtorcon
- python38Packages.uvicorn
- python38Packages.uvloop
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.alot
- python39Packages.anyio
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.channels
- python39Packages.cheroot
- python39Packages.daphne
- python39Packages.datasette
- python39Packages.foolscap
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.ldaptor
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.portend
- python39Packages.pproxy
- python39Packages.pytest-black
- python39Packages.pytest-trio
- python39Packages.service-identity
- python39Packages.tempora
- python39Packages.treq
- python39Packages.trio
- python39Packages.trustme
- python39Packages.txgithub
- python39Packages.txtorcon
- python39Packages.uvicorn
- python39Packages.uvloop
- syncplay
- tribler

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
