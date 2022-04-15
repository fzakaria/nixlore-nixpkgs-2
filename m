From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pixcat: init at 0.1.4
Date: Fri, 15 Apr 2022 19:06:01 +0000
Message-ID: <162556.c1100297758@nixpkgs.nixlore.dev>
In-Reply-To: <162556@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556#issuecomment-1100297758
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-162556]$ pixcat
Traceback (most recent call last):
  File "/nix/store/94slby15269b025idv3zyc3ndkrr372m-python3.9-pixcat-0.1.4/bin/.pixcat-wrapped", line 6, in <module>
    from pixcat.cli import main
  File "/nix/store/mns7r8m3gfgjaiiraxf7sprfychg54dj-python3.10-pixcat-0.1.4/lib/python3.10/site-packages/pixcat/__init__.py", line 6, in <module>
    from .image import Image
  File "/nix/store/mns7r8m3gfgjaiiraxf7sprfychg54dj-python3.10-pixcat-0.1.4/lib/python3.10/site-packages/pixcat/image.py", line 13, in <module>
    from PIL import Image as PILImage
  File "/nix/store/8byylwabglrkml3g3bmcvjyi10c4zvgr-python3.10-Pillow-9.0.1/lib/python3.10/site-packages/PIL/Image.py", line 89, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/8byylwabglrkml3g3bmcvjyi10c4zvgr-python3.10-Pillow-9.0.1/lib/python3.10/site-packages/PIL/__init__.py)
```
sadly not working for me
