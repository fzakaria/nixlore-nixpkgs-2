From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tweepy: 3.10.0 -> 4.0.0
Date: Sun, 26 Sep 2021 14:23:08 +0000
Message-ID: <139504.c927314520@nixpkgs.nixlore.dev>
In-Reply-To: <139504@nixpkgs.nixlore.dev>
References: <139504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139504#issuecomment-927314520
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
_____________________ ERROR collecting tests/test_core.py ______________________
ImportError while importing test module '/build/turses-0.3.1/tests/test_core.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_core.py:20: in <module>
    from turses.core import InputHandler, Controller
turses/core.py:15: in <module>
    from tweepy import TweepError
E   ImportError: cannot import name 'TweepError' from 'tweepy' (/nix/store/4mbhn45cxwxkrzsin0qbzhvf8lfa6jbx-python3.9-tweepy-4.0.0/lib/python3.9/site-packages/tweepy/__init__.py)
```
