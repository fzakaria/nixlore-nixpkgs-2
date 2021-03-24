From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cherrypy: unbreak
Date: Wed, 24 Mar 2021 18:23:50 +0000
Message-ID: <117498.c806055964@nixpkgs.nixlore.dev>
In-Reply-To: <117498@nixpkgs.nixlore.dev>
References: <117498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117498#issuecomment-806055964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117498` at 99d1a176 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bareos
- pepper
- tribler

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  14 packages built successfully:

- flexget
- mnemosyne
- python38Packages.WSME
- python38Packages.cherrypy
- python38Packages.pyalgotrade
- python38Packages.pylxd
- python38Packages.ws4py
- python38Packages.zerobin
- python39Packages.cherrypy
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.ws4py
- python39Packages.zerobin
- sabnzbd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cherrypy/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117498` at 99d1a176 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- bareos
- pepper
- samba4Full
- sambaFull
- tribler

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  14 packages built successfully:

- flexget
- mnemosyne
- python38Packages.WSME
- python38Packages.cherrypy
- python38Packages.pyalgotrade
- python38Packages.pylxd
- python38Packages.ws4py
- python38Packages.zerobin
- python39Packages.cherrypy
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.ws4py
- python39Packages.zerobin
- sabnzbd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cherrypy/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
