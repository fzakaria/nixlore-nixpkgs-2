From: "ihgann" <ihgann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termpdfpy is broken
Date: Thu, 28 Jul 2022 19:24:15 +0000
Message-ID: <126384.c1198543856@nixpkgs.nixlore.dev>
In-Reply-To: <126384@nixpkgs.nixlore.dev>
References: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384#issuecomment-1198543856
X-GitHub-Login: ihgann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this same error in both unstable and 22.05. Are we sure this was fixed?
```
Traceback (most recent call last):
  File "/nix/store/ni0xj1h378fk5am9nwb3s3ciglnn5y5y-termpdf.py-2019-10-03/bin/.termpdf.py-wrapped", line 55, in <module>
    import fitz
  File "/nix/store/gdqhmiwk8ps1hbdsiz5rfmgi0lp6cwcr-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/__init__.py", line 3, in <module>
    from fitz.fitz import *
  File "/nix/store/gdqhmiwk8ps1hbdsiz5rfmgi0lp6cwcr-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/fitz.py", line 18, in <module>
    from . import _fitz
ImportError: /nix/store/gdqhmiwk8ps1hbdsiz5rfmgi0lp6cwcr-python3.8-pymupdf-1.18.0/lib/python3.8/site-packages/fitz/_fitz.cpython-38-x86_64-linux-gnu.so: undefined symbol: jpeg_resync_to_restart
```
