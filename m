From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.0.15.1 -> 0.1.2
Date: Sat, 03 Jul 2021 19:33:28 +0000
Message-ID: <129170.c873459375@nixpkgs.nixlore.dev>
In-Reply-To: <129170@nixpkgs.nixlore.dev>
References: <129170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129170#issuecomment-873459375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-crfsuite doesn't work yet.
```pytb
_________________ ERROR collecting tests/test_itemsequence.py __________________
ImportError while importing test module '/build/python-crfsuite-0.9.7/tests/test_itemsequence.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_itemsequence.py:5: in <module>
    import pycrfsuite
pycrfsuite/__init__.py:2: in <module>
    from ._pycrfsuite import *
E   ModuleNotFoundError: No module named 'pycrfsuite._pycrfsuite'
```
