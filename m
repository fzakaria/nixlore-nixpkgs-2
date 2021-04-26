From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Mon, 26 Apr 2021 02:13:13 +0000
Message-ID: <120684.c826455273@nixpkgs.nixlore.dev>
In-Reply-To: <120684@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#issuecomment-826455273
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120684` at b068b351 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- bareos
- pepper
- python38Packages.stumpy
- python39Packages.hypothesmith
- tribler

  6 packages failed to build:

- python38Packages.pyls-black <https://gist.github.com/33f784bc4b3acbb4fba6b91519c41200>
- python38Packages.pylxd <https://gist.github.com/eef60a5a0fbbd863bab451105619d54d>
- spyder <https://gist.github.com/5bf5332308b7b6fc71563b2248a62ef6> (python38Packages.spyder)
- python39Packages.pyls-black <https://gist.github.com/9f2237d06036ac8c515364b5a734f64f>
- python39Packages.pylxd <https://gist.github.com/ee4600c325d0fd484665d8189327ed09>
- python39Packages.spyder <https://gist.github.com/17e7411b94bad6466a0181c3f3e941bc>

  5 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- noto-fonts-emoji
- qemu_full

  55 packages built successfully:

- black (python38Packages.black)
- black-macchiato (python38Packages.black-macchiato)
- errbot
- fava
- flexget
- mnemosyne
- python38Packages.WSME
- python38Packages.backports_functools_lru_cache
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.diagrams
- python38Packages.graphql-server-core
- python38Packages.hypothesmith
- python38Packages.irc
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_logging
- python38Packages.jaraco_text
- python38Packages.nototools
- python38Packages.papermill
- python38Packages.portend
- python38Packages.ptpython
- python38Packages.pyalgotrade
- python38Packages.pytest-black
- python38Packages.scancode-toolkit
- sqlite-utils (python38Packages.sqlite-utils)
- python38Packages.tempora
- python38Packages.typer
- python38Packages.web
- python38Packages.ws4py
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.diagrams
- python39Packages.graphql-server-core
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.nototools
- python39Packages.papermill
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pyalgotrade
- python39Packages.pytest-black
- python39Packages.scancode-toolkit
- python39Packages.sqlite-utils
- python39Packages.tempora
- python39Packages.typer
- python39Packages.web
- python39Packages.ws4py
- sabnzbd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120684` at b068b351 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- bareos
- pepper
- python39Packages.hypothesmith
- samba4Full
- sambaFull
- tribler

  7 packages failed to build:

- python38Packages.pyls-black <https://gist.github.com/eefd277d3d2a7b2cdd2efe062700933d>
- python38Packages.pylxd <https://gist.github.com/6db2661bb824bfd00638066f25bed710>
- spyder <https://gist.github.com/c076ae376a9c715c6592521bb9110ebc> (python38Packages.spyder)
- python38Packages.stumpy <https://gist.github.com/530f0876997c51699a28c4b35feec071>
- python39Packages.pyls-black <https://gist.github.com/a54c2a9a213a990543f02595b896c784>
- python39Packages.pylxd <https://gist.github.com/b86d77577cfaf29aabeaac8107fb24fd>
- python39Packages.spyder <https://gist.github.com/1c204c4caf2947ec3f564c1d1ec299b5>

  6 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- noto-fonts-emoji
- python38Packages.hypothesmith
- qemu_full

  55 packages built successfully:

- black (python38Packages.black)
- black-macchiato (python38Packages.black-macchiato)
- errbot
- fava
- flexget
- mnemosyne
- python38Packages.WSME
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
- python38Packages.nototools
- python38Packages.papermill
- python38Packages.portend
- python38Packages.ptpython
- python38Packages.pyalgotrade
- python38Packages.pytest-black
- python38Packages.scancode-toolkit
- sqlite-utils (python38Packages.sqlite-utils)
- python38Packages.tempora
- python38Packages.typer
- python38Packages.web
- python38Packages.ws4py
- python39Packages.backports_functools_lru_cache
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.diagrams
- python39Packages.graphql-server-core
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.nototools
- python39Packages.papermill
- python39Packages.portend
- python39Packages.ptpython
- python39Packages.pyalgotrade
- python39Packages.pytest-black
- python39Packages.scancode-toolkit
- python39Packages.sqlite-utils
- python39Packages.tempora
- python39Packages.typer
- python39Packages.web
- python39Packages.ws4py
- sabnzbd
- twitter-color-emoji

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
