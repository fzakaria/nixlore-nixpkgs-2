From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.regex: 2021.4.4 -> 2021.8.21
Date: Wed, 25 Aug 2021 08:37:46 +0000
Message-ID: <135606.c905300973@nixpkgs.nixlore.dev>
In-Reply-To: <135606@nixpkgs.nixlore.dev>
References: <135606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135606#issuecomment-905300973
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135606` at ca806fe7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- invoice2data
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
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.textacy

  1080 packages skipped due to time constraints:

- aiodnsbrute
- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apache-airflow
- apostrophe
- appdaemon
- archivebox
- aws-sam-cli
- azure-cli
- ...

  68 packages built successfully:

- black (python39Packages.black)
- black-macchiato (python39Packages.black-macchiato)
- clevercsv (python39Packages.clevercsv)
- deepdiff (python39Packages.deepdiff)
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.aresponses
- python38Packages.awesome-slugify
- python38Packages.backports_functools_lru_cache
- python38Packages.black
- python38Packages.black-macchiato
- python38Packages.clevercsv
- python38Packages.commentjson
- python38Packages.deepdiff
- python38Packages.graphql-server-core
- python38Packages.guessit
- python38Packages.ics
- python38Packages.jaraco_functools
- python38Packages.lark-parser
- python38Packages.libcst
- python38Packages.ptpython
- python38Packages.pygrok
- python38Packages.pyls-black
- python38Packages.pytest-black
- python38Packages.radish-bdd
- python38Packages.re-assert
- python38Packages.rebulk
- python38Packages.regex
- python38Packages.segments
- python38Packages.sqlite-utils
- python38Packages.tatsu
- python38Packages.titlecase
- python38Packages.uvloop
- python38Packages.wordfreq
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.aiohttp-socks
- python39Packages.aioresponses
- python39Packages.aresponses
- python39Packages.awesome-slugify
- python39Packages.backports_functools_lru_cache
- python39Packages.cheroot
- python39Packages.commentjson
- python39Packages.graphql-server-core
- python39Packages.guessit
- python39Packages.ics
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_text
- python39Packages.lark-parser
- python39Packages.libcst
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pygrok
- python39Packages.pytest-aiohttp
- python39Packages.pytest-black
- python39Packages.radish-bdd
- python39Packages.re-assert
- python39Packages.rebulk
- python39Packages.regex
- python39Packages.segments
- python39Packages.slackclient
- sqlite-utils (python39Packages.sqlite-utils)
- python39Packages.tatsu
- python39Packages.tempora
- python39Packages.titlecase
- python39Packages.uvloop
- python39Packages.wordfreq

--------

Result of `nixpkgs-review pr 135606` at ca806fe7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- invoice2data

  12 packages failed to build:

- black <https://gist.github.com/29fdb3a5456047e78b695349af357d6b> (python39Packages.black)
- python39Packages.aiohttp <https://gist.github.com/dea6b4fc72ccd261be84db7ed458bb68>
- python39Packages.aiohttp-cors <https://gist.github.com/9d30d225827c59f8e6eab5bc68a497f9>
- python39Packages.aioresponses <https://gist.github.com/9baa41f022aafba68a19aa533ead9de4>
- python39Packages.aresponses <https://gist.github.com/7dbd69ba72c7854442d25ef748e75484>
- python39Packages.backports_functools_lru_cache <https://gist.github.com/bf4c29cb34910de17f10c90ded7ecc17>
- python39Packages.jaraco_collections <https://gist.github.com/95e28e682d051532fad1df1bb18114a4>
- python39Packages.jaraco_functools <https://gist.github.com/0ed04080cab419db0a14a37bbfa8c695>
- python39Packages.jaraco_text <https://gist.github.com/d12e67ef9771d0e47125170cfd04bcf1>
- python39Packages.pytest-aiohttp <https://gist.github.com/4aa94c88054af4ce77a41d3f3d8c3295>
- python39Packages.pytest-black <https://gist.github.com/15983a87a85e49dd0d5ca2f076e50f87>
- python39Packages.uvloop <https://gist.github.com/c401bb318ac105143849208eacae8732>

  1152 packages skipped due to time constraints:

- aiodnsbrute
- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apache-airflow
- apostrophe
- appdaemon
- archivebox
- aws-sam-cli
- azure-cli
- ...

  14 packages built successfully:

- python38Packages.awesome-slugify
- python38Packages.re-assert
- python38Packages.regex
- python38Packages.titlecase
- python39Packages.awesome-slugify
- python39Packages.commentjson
- python39Packages.dateparser
- python39Packages.guessit
- python39Packages.lark-parser
- python39Packages.pygrok
- python39Packages.re-assert
- python39Packages.rebulk
- python39Packages.regex
- python39Packages.titlecase

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
