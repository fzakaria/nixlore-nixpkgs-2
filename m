From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailman-web does not build on 22.05 and unstable
Date: Mon, 13 Jun 2022 16:51:10 +0000
Message-ID: <177470.c1154155969@nixpkgs.nixlore.dev>
In-Reply-To: <177470@nixpkgs.nixlore.dev>
References: <177470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177470#issuecomment-1154155969
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof:
```
761ecd1061f27c429bd06b11e16f85d2b0db8a6e is the first bad commit
commit 761ecd1061f27c429bd06b11e16f85d2b0db8a6e
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Sun May 22 15:42:31 2022 +0200

    python39: 3.9.12 -> 3.9.13

    https://www.python.org/downloads/release/python-3913/
    https://blog.python.org/2022/05/python-3913-is-now-available.html

 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)


```
That's going to be fun :D
