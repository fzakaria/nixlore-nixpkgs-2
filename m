From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] pythonPackages.*: Disable tests, nasc: Fix compilation with gcc10
Date: Mon, 11 Jan 2021 11:00:04 +0000
Message-ID: <108925.c757875807@nixpkgs.nixlore.dev>
In-Reply-To: <108925@nixpkgs.nixlore.dev>
References: <108925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108925#issuecomment-757875807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108925` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- gnomecast
- python37Packages.guestfs
- python37Packages.optuna
- python38Packages.guestfs
- python38Packages.optuna
- python39Packages.cliff
- python39Packages.guestfs

  1 package failed to build and are new build failure:

- python37Packages.cliff: log was empty

54 packages built:

- afew
- lieer
- python37Packages.geopandas
- python37Packages.howdoi
- python37Packages.keep
- python37Packages.notmuch
- python37Packages.notmuch2
- python37Packages.osmnx
- python37Packages.pyls-black
- python37Packages.pyls-isort
- python37Packages.pyls-mypy
- python37Packages.pyls-spyder
- python37Packages.python-jsonrpc-server
- python37Packages.python-language-server
- python37Packages.pytile
- python37Packages.scrapy
- python37Packages.scrapy-deltafetch
- python37Packages.scrapy-fake-useragent
- python37Packages.scrapy-splash
- python37Packages.three-merge
- python37Packages.worldengine
- python38Packages.cliff
- python38Packages.geopandas
- python38Packages.howdoi
- python38Packages.keep
- python38Packages.notmuch
- python38Packages.notmuch2
- python38Packages.osmnx
- python38Packages.pyhaversion
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-jsonrpc-server
- python38Packages.python-language-server
- python38Packages.pytile
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.three-merge
- worldengine-cli (python38Packages.worldengine)
- python39Packages.howdoi
- python39Packages.keep
- python39Packages.notmuch
- python39Packages.notmuch2
- python39Packages.pyhaversion
- python39Packages.python-jsonrpc-server
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.three-merge
- python39Packages.worldengine
