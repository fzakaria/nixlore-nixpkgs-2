From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.web: 0.61 -> 0.62, fix build
Date: Sat, 28 Nov 2020 03:15:48 +0000
Message-ID: <105198.c735033404@nixpkgs.nixlore.dev>
In-Reply-To: <105198@nixpkgs.nixlore.dev>
References: <105198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105198#issuecomment-735033404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105198` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- bareos
- pepper

  5 packages failed to build:

- ceph
- ceph-client
- libceph
- sabnzbd
- samba4Full

  21 packages built:

- fava
- flexget
- mnemosyne
- python27Packages.dbutils
- python37Packages.WSME
- python37Packages.cheroot
- python37Packages.cherrypy
- python37Packages.dbutils
- python37Packages.pyalgotrade
- python37Packages.web
- python37Packages.ws4py
- python37Packages.zerobin
- python38Packages.WSME
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.dbutils
- python38Packages.pyalgotrade
- python38Packages.web
- python38Packages.ws4py
- python38Packages.zerobin
- tribler
```
building '/nix/store/mfxqm4m3qkd44k242h7cj27sfraprkn7-python3-3.8.6-env.drv'...
collision between `/nix/store/ycql9cr407lc8ws1bvx7b2d1qq7fvlvk-python3.8-jaraco.functools-3.0.1/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc' and `/nix/store/2y2y5cdjf7i1775yj71gqr0h410wxi53-python3.8-jaraco.collections-3.0.0/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc'
builder for '/nix/store/mfxqm4m3qkd44k242h7cj27sfraprkn7-python3-3.8.6-env.drv' failed with exit code 25                              
```
