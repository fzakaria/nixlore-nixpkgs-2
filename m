From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.5b1 -> 21.6b0
Date: Sat, 12 Jun 2021 05:01:43 +0000
Message-ID: <126642.c859999316@nixpkgs.nixlore.dev>
In-Reply-To: <126642@nixpkgs.nixlore.dev>
References: <126642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126642#issuecomment-859999316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126642` at 782a98ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pepper <https://gist.github.com/31a5c3a0d46c421f92198d95fd6c278e>
- python39Packages.hypothesmith <https://gist.github.com/6528e3ce840760b0cd5e57b4c4f6b660>

  13 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- home-assistant
- libceph
- noto-fonts-emoji
- python38Packages.hypothesmith
- python38Packages.stumpy
- python39Packages.teslajsonpy
- qemu_full
- ...

  71 packages built successfully:

- black (python38Packages.black)
- black-macchiato (python38Packages.black-macchiato)
- errbot
- fava
- flexget
- github-to-sqlite (python38Packages.github-to-sqlite)
- heisenbridge
- mnemosyne
- python38Packages.WSME
- python38Packages.authcaptureproxy
- python38Packages.backports_functools_lru_cache
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.diagrams
- python38Packages.graphql-server-core
- python38Packages.irc
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_logging
- python38Packages.jaraco_text
- python38Packages.mypy-boto3-builder
- python38Packages.nototools
- python38Packages.papermill
- python38Packages.pathy
- python38Packages.portend
- python38Packages.ptpython
- python38Packages.pyalgotrade
- python38Packages.pyls-black
- python38Packages.pylxd
- python38Packages.pytest-black
- python38Packages.scancode-toolkit
- python38Packages.spacy
- python38Packages.spacy-transformers
- spyder (python38Packages.spyder)
- sqlite-utils (python38Packages.sqlite-utils)
- python38Packages.tempora
- python38Packages.teslajsonpy
- python38Packages.textacy
- python38Packages.typer
- python38Packages.web
- python38Packages.ws4py
- python39Packages.authcaptureproxy
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.diagrams
- python39Packages.github-to-sqlite
- python39Packages.graphql-server-core
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.mypy-boto3-builder
- python39Packages.nototools
- python39Packages.papermill
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.pytest-black
- python39Packages.scancode-toolkit
- python39Packages.sqlite-utils
- python39Packages.tempora
- python39Packages.typer
- python39Packages.web
- python39Packages.ws4py
- sabnzbd
- tribler

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126642` at 782a98ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.stumpy
- python38Packages.textacy

  3 packages failed to build:

- home-assistant
- pepper <https://gist.github.com/9f1d9d067aa476bef038a3c8765fd11f>
- python39Packages.hypothesmith <https://gist.github.com/bb95a184f001947027b69f36e9b28fce>

  8 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- libceph
- noto-fonts-emoji
- python38Packages.hypothesmith
- python39Packages.teslajsonpy
- qemu_full

  68 packages built successfully:

- black (python38Packages.black)
- black-macchiato (python38Packages.black-macchiato)
- errbot
- fava
- flexget
- github-to-sqlite (python38Packages.github-to-sqlite)
- heisenbridge
- mnemosyne
- python38Packages.WSME
- python38Packages.authcaptureproxy
- python38Packages.backports_functools_lru_cache
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.diagrams
- python38Packages.graphql-server-core
- python38Packages.irc
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_logging
- python38Packages.jaraco_text
- python38Packages.mypy-boto3-builder
- python38Packages.nototools
- python38Packages.papermill
- python38Packages.pathy
- python38Packages.portend
- python38Packages.ptpython
- python38Packages.pyalgotrade
- python38Packages.pyls-black
- python38Packages.pylxd
- python38Packages.pytest-black
- python38Packages.scancode-toolkit
- spyder (python38Packages.spyder)
- sqlite-utils (python38Packages.sqlite-utils)
- python38Packages.tempora
- python38Packages.teslajsonpy
- python38Packages.typer
- python38Packages.web
- python38Packages.ws4py
- python39Packages.authcaptureproxy
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.diagrams
- python39Packages.github-to-sqlite
- python39Packages.graphql-server-core
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.mypy-boto3-builder
- python39Packages.nototools
- python39Packages.papermill
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.pytest-black
- python39Packages.scancode-toolkit
- python39Packages.sqlite-utils
- python39Packages.tempora
- python39Packages.typer
- python39Packages.web
- python39Packages.ws4py
- sabnzbd
- tribler

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
