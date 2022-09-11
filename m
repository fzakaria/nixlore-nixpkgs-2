From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-gvm: 22.7.0 -> 22.9.1
Date: Sun, 11 Sep 2022 10:14:21 +0000
Message-ID: <190544.c1242932268@nixpkgs.nixlore.dev>
In-Reply-To: <190544@nixpkgs.nixlore.dev>
References: <190544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190544#issuecomment-1242932268
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies seem to be missing
```
[nix-shell:~/.cache/nixpkgs-review/pr-190544]$ ./results/gvm-tools/bin/gvm-cli 
Traceback (most recent call last):
  File "/nix/store/s0l4v24sw7462lh8jps3rrg00984i65y-python3.10-gvm-tools-22.6.1/bin/.gvm-cli-wrapped", line 6, in <module>
    from gvmtools.cli import main
  File "/nix/store/l4hr3pmx8i8hkryn9acm5nbf9m9l70i1-python3.9-gvm-tools-22.6.1/lib/python3.9/site-packages/gvmtools/cli.py", line 24, in <module>
    from gvm.protocols.latest import Osp
  File "/nix/store/p0vy8h1h0i570cqm10qnj4qq0ghx7bzz-python3.9-python-gvm-22.9.0/lib/python3.9/site-packages/gvm/protocols/latest.py", line 37, in <module>
    from .gmpv224 import (
  File "/nix/store/p0vy8h1h0i570cqm10qnj4qq0ghx7bzz-python3.9-python-gvm-22.9.0/lib/python3.9/site-packages/gvm/protocols/gmpv224/__init__.py", line 32, in <module>
    from gvm.connections import GvmConnection
  File "/nix/store/p0vy8h1h0i570cqm10qnj4qq0ghx7bzz-python3.9-python-gvm-22.9.0/lib/python3.9/site-packages/gvm/connections.py", line 33, in <module>
    from lxml import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/jwk0yk2v9qhw4bbm5qxjmgg5q1lfim9k-python3.9-lxml-4.9.1/lib/python3.9/site-packages/lxml/__init__.py)
```
