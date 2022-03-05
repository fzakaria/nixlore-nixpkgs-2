From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pixcat: init at 0.1.4
Date: Sat, 05 Mar 2022 19:15:47 +0000
Message-ID: <162556.c1059818023@nixpkgs.nixlore.dev>
In-Reply-To: <162556@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556#issuecomment-1059818023
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the binary yields:
```
[nix-shell:~/.cache/nixpkgs-review/pr-162556]$ ./results/python310Packages.pixcat/bin/pixcat 
Traceback (most recent call last):
  File "/nix/store/31v993wmnbx224pp7a52mfqwqy1cznr2-python3.10-pixcat-0.1.4/bin/.pixcat-wrapped", line 6, in <module>
    from pixcat.cli import main
  File "/nix/store/aswlxm65csr4zg6vpc2nl2dcs90japyg-python3.9-pixcat-0.1.4/lib/python3.9/site-packages/pixcat/__init__.py", line 6, in <module>
    from .image import Image
  File "/nix/store/aswlxm65csr4zg6vpc2nl2dcs90japyg-python3.9-pixcat-0.1.4/lib/python3.9/site-packages/pixcat/image.py", line 13, in <module>
    from PIL import Image as PILImage
  File "/nix/store/di5wrndvwlg3yvw7y264mybx7ab4gy1d-python3.9-Pillow-9.0.0/lib/python3.9/site-packages/PIL/Image.py", line 89, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/di5wrndvwlg3yvw7y264mybx7ab4gy1d-python3.9-Pillow-9.0.0/lib/python3.9/site-packages/PIL/__init__.py)
```
Are you sure that you tested all binaries like stated in your comment?
