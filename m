From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.*: bump packages I maintain
Date: Tue, 29 Sep 2020 20:44:53 +0000
Message-ID: <99102.c700976125@nixpkgs.nixlore.dev>
In-Reply-To: <99102@nixpkgs.nixlore.dev>
References: <99102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99102#issuecomment-700976125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures are broken on master as well:
```
https://github.com/NixOS/nixpkgs/pull/99102
3 packages marked as broken and skipped:
bareos pepper sabnzbd

55 packages built:
ceph ceph-client errbot fava flexget libceph mnemosyne nix-prefetch-github pypi2nix python37Packages.WSME python37Packages.backports_functools_lru_cache python37Packages.cheroot python37Packages.cherrypy python37Packages.elementpath python37Packages.fints python37Packages.heudiconv python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_functools python37Packages.jaraco_logging python37Packages.jaraco_text python37Packages.nipype python37Packages.nix-prefetch-github python37Packages.portend python37Packages.pyalgotrade python37Packages.pybids python37Packages.pytest-black python37Packages.sepaxml python37Packages.tempora python37Packages.ws4py python37Packages.xmlschema python37Packages.zerobin python38Packages.WSME python38Packages.backports_functools_lru_cache python38Packages.cheroot python38Packages.cherrypy python38Packages.elementpath python38Packages.fints python38Packages.irc python38Packages.jaraco_collections python38Packages.jaraco_functools python38Packages.jaraco_logging python38Packages.jaraco_text python38Packages.nipype python38Packages.portend python38Packages.pyalgotrade python38Packages.pybids python38Packages.pytest-black python38Packages.sepaxml python38Packages.tempora python38Packages.ws4py python38Packages.xmlschema python38Packages.zerobin samba4Full tribler
```
