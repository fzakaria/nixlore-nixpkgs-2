From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 8.1.1 -> 9.0.1
Date: Thu, 08 Dec 2022 13:03:40 +0000
Message-ID: <205027.c1342704545@nixpkgs.nixlore.dev>
In-Reply-To: <205027@nixpkgs.nixlore.dev>
References: <205027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205027#issuecomment-1342704545
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to run for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-205027]$ ./results/mitmproxy/bin/mitmproxy --help
Traceback (most recent call last):
  File "/nix/store/j5b7j8ph4gn7r7qizrvws86nkg3965rk-python3.10-mitmproxy-9.0.1/bin/.mitmproxy-wrapped", line 6, in <module>
    from mitmproxy.tools.main import mitmproxy
  File "/nix/store/ss9rcik1klipl4dby23aanfxi74aikx4-python3.9-mitmproxy-9.0.1/lib/python3.9/site-packages/mitmproxy/tools/main.py", line 9, in <module>
    from mitmproxy import exceptions, master
  File "/nix/store/ss9rcik1klipl4dby23aanfxi74aikx4-python3.9-mitmproxy-9.0.1/lib/python3.9/site-packages/mitmproxy/master.py", line 7, in <module>
    from mitmproxy import eventsequence
  File "/nix/store/ss9rcik1klipl4dby23aanfxi74aikx4-python3.9-mitmproxy-9.0.1/lib/python3.9/site-packages/mitmproxy/eventsequence.py", line 6, in <module>
    from mitmproxy import http
  File "/nix/store/ss9rcik1klipl4dby23aanfxi74aikx4-python3.9-mitmproxy-9.0.1/lib/python3.9/site-packages/mitmproxy/http.py", line 26, in <module>
    from mitmproxy.net import encoding
  File "/nix/store/ss9rcik1klipl4dby23aanfxi74aikx4-python3.9-mitmproxy-9.0.1/lib/python3.9/site-packages/mitmproxy/net/encoding.py", line 13, in <module>
    import zstandard as zstd
  File "/nix/store/lg2l85kqb1x9i9by2g4mjya3d4rpn21l-python3.9-zstandard-0.19.0/lib/python3.9/site-packages/zstandard/__init__.py", line 39, in <module>
    from .backend_c import *  # type: ignore
ModuleNotFoundError: No module named 'zstandard.backend_c'
```
