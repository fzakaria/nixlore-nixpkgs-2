From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] browsr: init at 1.10.7
Date: Wed, 31 May 2023 19:15:28 +0000
Message-ID: <235212.c1570791544@nixpkgs.nixlore.dev>
In-Reply-To: <235212@nixpkgs.nixlore.dev>
References: <235212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235212#issuecomment-1570791544
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running nixpkgs-review and start the binary but got
```
Traceback (most recent call last):
  File "/nix/store/0xgsx7pxsjg7agd934yiv431vpf1kx26-browsr-1.10.4/bin/.browsr-wrapped", line 6, in <module>
    from browsr.__main__ import browsr
  File "/nix/store/0xgsx7pxsjg7agd934yiv431vpf1kx26-browsr-1.10.4/lib/python3.10/site-packages/browsr/__init__.py", line 5, in <module>
    from .browsr import Browsr
  File "/nix/store/0xgsx7pxsjg7agd934yiv431vpf1kx26-browsr-1.10.4/lib/python3.10/site-packages/browsr/browsr.py", line 21, in <module>
    from rich_pixels import Pixels
  File "/nix/store/9fqz3bjjxrpy2braj0lm91dl2xqq6fmi-python3.11-rich-pixels-2.1.1/lib/python3.11/site-packages/rich_pixels/__init__.py", line 1, in <module>
    from rich_pixels._pixel import Pixels
  File "/nix/store/9fqz3bjjxrpy2braj0lm91dl2xqq6fmi-python3.11-rich-pixels-2.1.1/lib/python3.11/site-packages/rich_pixels/_pixel.py", line 6, in <module>
    from PIL import Image as PILImageModule
  File "/nix/store/6yaclnj56s92z1gm1mfrsdby2dw4p03c-python3.11-pillow-9.4.0/lib/python3.11/site-packages/PIL/Image.py", line 103, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/6yaclnj56s92z1gm1mfrsdby2dw4p03c-python3.11-pillow-9.4.0/lib/python3.11/site-packages/PIL/__init__.py)
```
