From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 01:32:42 +0000
Message-ID: <135607.c905098728@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905098728
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but does not work.
```
building '/nix/store/q781h2mz5pwgvcmg4wwhkly43llc85zp-python3-3.9.6-env.drv'...
created 283 symlinks in user environment
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import wx
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/187bwr9g29405apfm7l6hr3jcsdbcfkm-python3-3.9.6-env/lib/python3.9/site-packages/wx/__init__.py", line 17, in <module>
    from wx.core import *
  File "/nix/store/187bwr9g29405apfm7l6hr3jcsdbcfkm-python3-3.9.6-env/lib/python3.9/site-packages/wx/core.py", line 12, in <module>
    from ._core import *
ImportError: libwx_gtk3u_core-3.1.so.5: cannot open shared object file: No such file or directory
```
