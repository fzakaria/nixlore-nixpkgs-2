From: "jbg" <jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3-3.12.0a3: build broken (at least on macOS)
Date: Mon, 02 Jan 2023 00:44:02 +0000
Message-ID: <208693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208693
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build python3

### Build log
```
building '/nix/store/vfqf5hykv225zvb0yba438xf6pjfg5y1-python3-3.12.0a3.drv'...
unpacking sources
unpacking source archive /nix/store/v0xdx4wij1zly1lwff89plnwknbk0cir-Python-3.12.0a3.tar.xz
source root is Python-3.12.0a3
setting SOURCE_DATE_EPOCH to timestamp 1670351720 of file Python-3.12.0a3/Misc/NEWS
patching sources
applying patch /nix/store/jqin2kzvzrvi30cxda5zp7qz1fanmz7v-no-ldconfig.patch
patching file Lib/ctypes/util.py
applying patch /nix/store/r112dk8w7zvdjipki58ch00m825li7fq-virtualenv-permissions.patch
patching file Lib/venv/__init__.py
Hunk #1 succeeded at 450 with fuzz 2 (offset 71 lines).
applying patch /nix/store/lpfs02z2i2hamz9f50p4bz6v0fs0600j-mimetypes.patch
patching file Lib/mimetypes.py
Hunk #1 succeeded at 46 (offset 6 lines).
applying patch /nix/store/qy6yc7y93ljb5ad8a0f8q5nv652lycah-darwin-libutil.patch
patching file Modules/posixmodule.c
Hunk #1 succeeded at 7263 (offset 5 lines).
applying patch /nix/store/jz4vxbi3acip31frway73anbqzkf6cwy-python-3.x-distutils-C++.patch
patching file Lib/_osx_support.py
can't find file to patch at input line 28
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/Lib/distutils/cygwinccompiler.py b/Lib/distutils/cygwinccompiler.py
|index 66c12dd358..dddb9fd2d4 100644
|--- a/Lib/distutils/cygwinccompiler.py
|+++ b/Lib/distutils/cygwinccompiler.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
4 out of 4 hunks ignored
can't find file to patch at input line 88
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/Lib/distutils/sysconfig.py b/Lib/distutils/sysconfig.py
|index 3414a761e7..f1af560cc1 100644
|--- a/Lib/distutils/sysconfig.py
|+++ b/Lib/distutils/sysconfig.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
3 out of 3 hunks ignored
can't find file to patch at input line 155
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/Lib/distutils/unixccompiler.py b/Lib/distutils/unixccompiler.py
|index d00c48981e..4a3d271fee 100644
|--- a/Lib/distutils/unixccompiler.py
|+++ b/Lib/distutils/unixccompiler.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
3 out of 3 hunks ignored
patching file Makefile.pre.in
Hunk #1 FAILED at 732.
1 out of 1 hunk FAILED -- saving rejects to file Makefile.pre.in.rej
error: builder for '/nix/store/vfqf5hykv225zvb0yba438xf6pjfg5y1-python3-3.12.0a3.drv' failed with exit code 1
```

### Notify maintainers
@fridh

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels: `"nixpkgs, stable-21.11-darwin"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208693
