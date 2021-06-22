From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.29.0 -> 0.30.0; dynamically link; cleanup
Date: Tue, 22 Jun 2021 21:03:28 +0000
Message-ID: <127672.c866331836@nixpkgs.nixlore.dev>
In-Reply-To: <127672@nixpkgs.nixlore.dev>
References: <127672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127672#issuecomment-866331836
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/w5z0jvyzwjqbdxsnd5zhifpgdndhbbbg-python2.7-oildev-unstable-2021-02-26.drv' failed with exit code 1; last 10 log lines:
  
  OK
  -rwxr-xr-x 1 nixbld nixbld 34776 Jun 22 20:32 _devbuild/bin/time-helper
  Removing _devbuild/help/*
  Traceback (most recent call last):
    File "doctools/cmark.py", line 36, in <module>
      cmark = ctypes.CDLL(libname)
    File "/nix/store/qlfall352ps00z00cda6by3xrd2m88fv-python-2.7.18/lib/python2.7/ctypes/__init__.py", line 361, in __init__
      self._handle = _dlopen(self._name, mode)
  OSError: /nix/store/5jhkfg9z7r806pjlrkpyqqy5qqp3y2bx-cmark-0.30.0-bin/lib/libcmark.so: cannot open shared object file: No such file or directory
```
Similar for darwin.
