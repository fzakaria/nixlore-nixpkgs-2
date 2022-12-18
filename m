From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsz: 4.1.0 -> 4.2.1
Date: Sun, 18 Dec 2022 09:36:23 +0000
Message-ID: <205508.c1356756618@nixpkgs.nixlore.dev>
In-Reply-To: <205508@nixpkgs.nixlore.dev>
References: <205508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205508#issuecomment-1356756618
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem to want to run anymore, but it seems to be an issue with zstandard?
```
[nix-shell:~/.cache/nixpkgs-review/pr-205508]$ nsz 
Traceback (most recent call last):
  File "/nix/store/yg9zi1fn6c89m2mpa2n3s0l8q50qfsz7-python3.10-nsz-4.2.1/bin/.nsz-wrapped", line 6, in <module>
    from nsz import main
  File "/nix/store/7vbv5mnd7jxrvcnwmwqj7rcvk9z86k7x-python3.9-nsz-4.2.1/lib/python3.9/site-packages/nsz/__init__.py", line 12, in <module>
    from nsz.BlockCompressor import blockCompress
  File "/nix/store/7vbv5mnd7jxrvcnwmwqj7rcvk9z86k7x-python3.9-nsz-4.2.1/lib/python3.9/site-packages/nsz/BlockCompressor.py", line 6, in <module>
    from zstandard import ZstdCompressionParameters, ZstdCompressor
  File "/nix/store/ym392sdrqx89qp2sxnwbmgnqb6r9h4xi-python3.9-zstandard-0.19.0/lib/python3.9/site-packages/zstandard/__init__.py", line 39, in <module>
    from .backend_c import *  # type: ignore
ModuleNotFoundError: No module named 'zstandard.backend_c'
```
