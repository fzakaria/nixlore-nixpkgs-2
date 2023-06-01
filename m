From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `b1d30570`
Date: Thu, 01 Jun 2023 19:55:15 +0000
Message-ID: <235426.c1572684960@nixpkgs.nixlore.dev>
In-Reply-To: <235426@nixpkgs.nixlore.dev>
References: <235426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235426#issuecomment-1572684960
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > tests/block/test_block_2.py /nix/store/2n1ma7vdb7312vhrbccmv97nhx0q5snc-pytest-check-hook/nix-support/setup-hook: line 53:   248 Killed                  /nix/store/6wnk0fn9zikc5ydxp91pbzhp7sc78cnz-python3-3.9.16/bin/python3.9 -m pytest
```
appears to be OOM killed
