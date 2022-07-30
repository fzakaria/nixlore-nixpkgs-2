From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: fix tests
Date: Sat, 30 Jul 2022 13:40:55 +0000
Message-ID: <183963.c1200159904@nixpkgs.nixlore.dev>
In-Reply-To: <183963@nixpkgs.nixlore.dev>
References: <183963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183963#issuecomment-1200159904
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gui part still seems to be broken.
```
$ ./results/maestral-gui/bin/maestral_qt 
Traceback (most recent call last):
  File "/nix/store/qv01jrz8l25jzj2hshpz1nkxbg0alc4g-maestral-qt-1.5.3/bin/.maestral_qt-wrapped", line 6, in <module>
    from maestral_qt.__main__ import main
  File "/nix/store/qv01jrz8l25jzj2hshpz1nkxbg0alc4g-maestral-qt-1.5.3/lib/python3.10/site-packages/maestral_qt/__main__.py", line 7, in <module>
    from maestral_qt.main import run
  File "/nix/store/qv01jrz8l25jzj2hshpz1nkxbg0alc4g-maestral-qt-1.5.3/lib/python3.10/site-packages/maestral_qt/main.py", line 37, in <module>
    from maestral.errors import KeyringAccessError
ModuleNotFoundError: No module named 'maestral.errors'
