From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] pythonPackages.*: Disable tests, nasc: Fix compilation with gcc10
Date: Sun, 10 Jan 2021 12:04:48 +0000
Message-ID: <108925.c757465178@nixpkgs.nixlore.dev>
In-Reply-To: <108925@nixpkgs.nixlore.dev>
References: <108925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108925#issuecomment-757465178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108925` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- gnomecast
- python39Packages.cliff

  4 packages failed to build and are new build failures:

- python37Packages.cliff: log was empty
- python37Packages.worldengine: log https://termbin.com/j479 <https://termbin.com/j479>
- python38Packages.worldengine: log https://termbin.com/x5zr <https://termbin.com/x5zr>
- python39Packages.worldengine: log https://termbin.com/dud9 <https://termbin.com/dud9>

51 packages built:

- afew
- lieer (gmailieer)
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.pyls-spyder:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.pyls-spyder:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
