From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.furo: 2023.7.26 -> 2023.9.10
Date: Sun, 20 Aug 2023 02:19:37 +0000
Message-ID: <250255.c1685157149@nixpkgs.nixlore.dev>
In-Reply-To: <250255@nixpkgs.nixlore.dev>
References: <250255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250255#issuecomment-1685157149
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250255` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python310Packages.flask-appbuilder
- python310Packages.flask-appbuilder.dist
- python310Packages.pytest-quickcheck
- python310Packages.pytest-quickcheck.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.pytest-quickcheck
- python311Packages.pytest-quickcheck.dist

  134 packages failed to build:

- adenum
- apache-airflow
- apache-airflow.dist
- calibre-web
- calibre-web.dist
- cantoolz
- cantoolz.dist
- cmake-language-server
- cmake-language-server.dist
- fava
- fava.dist
- git-remote-codecommit
- git-remote-codecommit.dist
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- ledfx
- ledfx.dist
- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- minigalaxy
- minigalaxy.dist
- octoprint
- octoprint.dist
- open-stage-control
- pentestgpt
- pentestgpt.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python310Packages.pgcli)
- pgcli.dist (python310Packages.pgcli.dist)
- pianotrans
- pianotrans.dist
- pwndbg
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- pyload-ng
- pyload-ng.dist
- python310Packages.flask-babel
- python310Packages.flask-babel.dist
- python310Packages.flask-babel.doc
- python310Packages.flask-security-too
- python310Packages.flask-security-too.dist
- python310Packages.jedi-language-server
- python310Packages.jedi-language-server.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.lsprotocol
- python310Packages.lsprotocol.dist
- python310Packages.mido
- python310Packages.mido.dist
- python310Packages.nox
- python310Packages.nox.dist
- python310Packages.pgspecial
- python310Packages.pgspecial.dist
- python310Packages.pgvector
- python310Packages.pgvector.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist
- python310Packages.psycopg
- python310Packages.psycopg.dist
- python310Packages.psycopg.doc
- python310Packages.pygls
- python310Packages.pygls.dist
- python310Packages.pyproject-api
- python310Packages.pyproject-api.dist
- python310Packages.pyproject-api.doc
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python310Packages.python-rtmidi
- python310Packages.python-rtmidi.dist
- python310Packages.routeros-api
- python310Packages.routeros-api.dist
- python310Packages.scikit-rf
- python310Packages.scikit-rf.dist
- python310Packages.tox
- python310Packages.tox.dist
- python311Packages.flask-babel
- python311Packages.flask-babel.dist
- python311Packages.flask-babel.doc
- python311Packages.jedi-language-server
- python311Packages.jedi-language-server.dist
- python311Packages.lsprotocol
- python311Packages.lsprotocol.dist
- python311Packages.mido
- python311Packages.mido.dist
- python311Packages.nox
- python311Packages.nox.dist
- python311Packages.pgcli
- python311Packages.pgcli.dist
- python311Packages.pgspecial
- python311Packages.pgspecial.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.psycopg
- python311Packages.psycopg.dist
- python311Packages.psycopg.doc
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.pygls
- python311Packages.pygls.dist
- python311Packages.pyproject-api
- python311Packages.pyproject-api.dist
- python311Packages.pyproject-api.doc
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.python-rtmidi
- python311Packages.python-rtmidi.dist
- python311Packages.routeros-api
- python311Packages.routeros-api.dist
- python311Packages.scikit-rf
- python311Packages.scikit-rf.dist
- python311Packages.tox
- python311Packages.tox.dist
- ruff-lsp
- ruff-lsp.dist
- searx
- searx.dist
- searxng
- searxng.dist
- selinux-python
- selinux-sandbox
- setools
- setools.dist
- turses
- turses.dist
- twtxt
- twtxt.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd

  4 packages built:

- python310Packages.furo
- python310Packages.furo.dist
- python311Packages.furo
- python311Packages.furo.dist

--------

Result of `nixpkgs-review pr 250255` at be160f8f run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- ledfx
- libretranslate
- pwndbg
- python310Packages.flask-appbuilder
- python310Packages.libretranslate
- python311Packages.flask-appbuilder
- python311Packages.libretranslate
- searxng

  12 packages failed to build:

- apache-airflow
- pgadmin4 <https://gist.github.com/natsukium/e13a660d1f0f98dae03009759e0506af>
- pgadmin4-desktopmode <https://gist.github.com/natsukium/0a580f0c595ad911c1f1a6ab166bc876>
- pyload-ng
- python310Packages.pgvector <https://gist.github.com/natsukium/0ba8d6401b84f6d33c6b0be07e7dd91d>
- python310Packages.pytest-postgresql
- python310Packages.scikit-rf <https://gist.github.com/natsukium/57c45143c8ef6b44310c99b90b68c911>
- python311Packages.pgvector <https://gist.github.com/natsukium/c42861ea72dd8bd9fd05a434470120cb>
- python311Packages.pytest-postgresql <https://gist.github.com/natsukium/1312e92b73a5229168f058c68f8c95c7>
- python311Packages.scikit-rf <https://gist.github.com/natsukium/004daa80cd847a8593a257be0e8098aa>
- vimPlugins.YouCompleteMe
- ycmd <https://gist.github.com/natsukium/c21f6a7635094d73e8fb04038024b50b>

  67 packages built successfully:

- adenum
- bepasty
- bitbake-language-server
- calibre-web
- cantoolz
- cmake-language-server
- fava
- git-remote-codecommit
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- octoprint
- pgcli (python311Packages.pgcli)
- pianotrans
- pwntools (python311Packages.pwntools)
- python310Packages.flask-babel
- python310Packages.flask-babel.doc
- python310Packages.flask-security-too
- python310Packages.furo
- python310Packages.jedi-language-server
- python310Packages.libpcap
- python310Packages.lsprotocol
- python310Packages.mido
- python310Packages.nox
- python310Packages.pgcli
- python310Packages.pgspecial
- python310Packages.piano-transcription-inference
- python310Packages.pkg-about
- python310Packages.psycopg
- python310Packages.psycopg.doc
- python310Packages.pwntools
- python310Packages.pycyphal
- python310Packages.pygls
- python310Packages.pyproject-api
- python310Packages.pyproject-api.doc
- python310Packages.python-lsp-ruff
- python310Packages.python-rtmidi
- python310Packages.routeros-api
- python310Packages.tox
- python311Packages.flask-babel
- python311Packages.flask-babel.doc
- python311Packages.flask-security-too
- python311Packages.furo
- python311Packages.jedi-language-server
- python311Packages.libpcap
- python311Packages.lsprotocol
- python311Packages.mido
- python311Packages.nox
- python311Packages.pgspecial
- python311Packages.piano-transcription-inference
- python311Packages.pkg-about
- python311Packages.psycopg
- python311Packages.psycopg.doc
- python311Packages.pycyphal
- python311Packages.pygls
- python311Packages.pyproject-api
- python311Packages.pyproject-api.doc
- python311Packages.python-lsp-ruff
- python311Packages.python-rtmidi
- python311Packages.routeros-api
- python311Packages.tox
- ruff-lsp
- turses
- twtxt
- vscode-extensions.ms-python.python
- yakut

--------

Result of `nixpkgs-review pr 250255` at be160f8f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.flask-appbuilder
- python311Packages.flask-appbuilder

  2 packages failed to build:

- apache-airflow
- pyload-ng

  87 packages built successfully:

- adenum
- bepasty
- bitbake-language-server
- calibre-web
- cantoolz
- cmake-language-server
- fava
- git-remote-codecommit
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- ledfx
- libretranslate (python311Packages.libretranslate)
- minigalaxy
- octoprint
- open-stage-control
- pgadmin4
- pgadmin4-desktopmode
- pgcli (python311Packages.pgcli)
- pianotrans
- pwndbg
- pwntools (python311Packages.pwntools)
- python310Packages.flask-babel
- python310Packages.flask-babel.doc
- python310Packages.flask-security-too
- python310Packages.furo
- python310Packages.jedi-language-server
- python310Packages.libpcap
- python310Packages.libretranslate
- python310Packages.lsprotocol
- python310Packages.mido
- python310Packages.nox
- python310Packages.pgcli
- python310Packages.pgspecial
- python310Packages.pgvector
- python310Packages.piano-transcription-inference
- python310Packages.pkg-about
- python310Packages.psycopg
- python310Packages.psycopg.doc
- python310Packages.pwntools
- python310Packages.pycyphal
- python310Packages.pygls
- python310Packages.pyproject-api
- python310Packages.pyproject-api.doc
- python310Packages.pytest-postgresql
- python310Packages.python-lsp-ruff
- python310Packages.python-rtmidi
- python310Packages.routeros-api
- python310Packages.scikit-rf
- python310Packages.tox
- python311Packages.flask-babel
- python311Packages.flask-babel.doc
- python311Packages.flask-security-too
- python311Packages.furo
- python311Packages.jedi-language-server
- python311Packages.libpcap
- python311Packages.lsprotocol
- python311Packages.mido
- python311Packages.nox
- python311Packages.pgspecial
- python311Packages.pgvector
- python311Packages.piano-transcription-inference
- python311Packages.pkg-about
- python311Packages.psycopg
- python311Packages.psycopg.doc
- python311Packages.pycyphal
- python311Packages.pygls
- python311Packages.pyproject-api
- python311Packages.pyproject-api.doc
- python311Packages.pytest-postgresql
- python311Packages.python-lsp-ruff
- python311Packages.python-rtmidi
- python311Packages.routeros-api
- python311Packages.scikit-rf
- python311Packages.tox
- ruff-lsp
- searxng
- selinux-python
- selinux-sandbox
- setools
- turses
- twtxt
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- yakut
- ycmd
