From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apycula: 0.3.1 -> 0.4
Date: Fri, 17 Jun 2022 14:54:39 +0000
Message-ID: <178011.r1010614939@nixpkgs.nixlore.dev>
In-Reply-To: <178011@nixpkgs.nixlore.dev>
References: <178011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178011#pullrequestreview-1010614939
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nextpnr fails to route, will investigate later.
```text
Info: Program finished normally.
Traceback (most recent call last):
  File "/nix/store/5y92a3zdflqbdlzxda73cg7fvn31jdmc-python3.10-apycula-0.4/bin/.gowin_pack-wrapped", line 6, in <module>
    from apycula.gowin_pack import main
  File "/nix/store/5y92a3zdflqbdlzxda73cg7fvn31jdmc-python3.10-apycula-0.4/lib/python3.10/site-packages/apycula/gowin_pack.py", line 12, in <module>
    from apycula import chipdb
  File "/nix/store/5y92a3zdflqbdlzxda73cg7fvn31jdmc-python3.10-apycula-0.4/lib/python3.10/site-packages/apycula/chipdb.py", line 7, in <module>
    import apycula.fuse_h4x as fuse
  File "/nix/store/5y92a3zdflqbdlzxda73cg7fvn31jdmc-python3.10-apycula-0.4/lib/python3.10/site-packages/apycula/fuse_h4x.py", line 3, in <module>
    from PIL import Image
  File "/nix/store/ya4srrj6669jn3xk2j88xf9r47j2lf2n-python3.8-Pillow-8.3.2/lib/python3.8/site-packages/PIL/Image.py", line 114, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/ya4srrj6669jn3xk2j88xf9r47j2lf2n-python3.8-Pillow-8.3.2/lib/python3.8/site-packages/PIL/__init__.py)
```
