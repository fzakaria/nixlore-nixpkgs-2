From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Fri, 20 Nov 2020 22:25:21 +0000
Message-ID: <96456.r535817425@nixpkgs.nixlore.dev>
In-Reply-To: <96456@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#pullrequestreview-535817425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Look better, thanks!
Additional improvements can be done in another PR

failures are all related to `pytest-tesmon` failing in master right now
```
[45 built (2 failed), 32 copied (76.2 MiB), 18.9 MiB DL]
error: build of '/nix/store/3vcjwdbkw6gfyn817x01amli7ilca8b9-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/96456
2 packages marked as broken and skipped:
bareos pepper

1 package blacklisted:
tests.nixos-functions.nixosTest-test

21 packages failed to build:
ceph ceph-client fava flexget libceph mnemosyne python37Packages.WSME python37Packages.cheroot python37Packages.cherrypy python37Packages.pyalgotrade python37Packages.ws4py python37Packages.zerobin python38Packages.WSME python38Packages.cheroot python38Packages.cherrypy python38Packages.pyalgotrade python38Packages.ws4py python38Packages.zerobin sabnzbd sambaFull tribler

42 packages built:
black black-macchiato errbot nix-prefetch-github noto-fonts-emoji pypi2nix python37Packages.backports_functools_lru_cache python37Packages.black python37Packages.black-macchiato python37Packages.graphql-server-core python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_functools python37Packages.jaraco_logging python37Packages.jaraco_text python37Packages.nix-prefetch-github python37Packages.nototools python37Packages.papermill python37Packages.portend python37Packages.pyls-black python37Packages.pytest-black python37Packages.slackclient python37Packages.stumpy python37Packages.tempora python37Packages.uarray python38Packages.backports_functools_lru_cache python38Packages.graphql-server-core python38Packages.irc python38Packages.jaraco_collections python38Packages.jaraco_functools python38Packages.jaraco_logging python38Packages.jaraco_text python38Packages.nototools python38Packages.papermill python38Packages.portend python38Packages.pyls-black python38Packages.pytest-black python38Packages.slackclient python38Packages.stumpy python38Packages.tempora python38Packages.uarray twitter-color-emoji
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
