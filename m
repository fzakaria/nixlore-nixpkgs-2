From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.twill: 3.0.1 -> 3.0.2
Date: Mon, 11 Apr 2022 15:55:53 +0000
Message-ID: <168271.c1095238218@nixpkgs.nixlore.dev>
In-Reply-To: <168271@nixpkgs.nixlore.dev>
References: <168271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168271#issuecomment-1095238218
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-168271]$ python3
Python 3.10.3 (main, Mar 16 2022, 11:40:29) [GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import twill
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/4qwfdig1p3p90g7vrlwij7ayz83r2vhm-python3.9-twill-3.0.2/lib/python3.9/site-packages/twill/__init__.py", line 106, in <module>
    from .browser import browser  # noqa: ignore=E402
  File "/nix/store/4qwfdig1p3p90g7vrlwij7ayz83r2vhm-python3.9-twill-3.0.2/lib/python3.9/site-packages/twill/browser.py", line 10, in <module>
    from lxml import html
  File "/nix/store/glj95237s7dwm9s4sq91z4z96j6vsd5k-python3.9-lxml-4.8.0/lib/python3.9/site-packages/lxml/html/__init__.py", line 53, in <module>
    from .. import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/glj95237s7dwm9s4sq91z4z96j6vsd5k-python3.9-lxml-4.8.0/lib/python3.9/site-packages/lxml/__init__.py)
>>> 
KeyboardInterrupt
>>> 

```
It built though I could not run but maybe only for me.
