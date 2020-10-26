From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Cocoa to propagatedBuildInputs for tk
Date: Mon, 26 Oct 2020 14:04:15 +0000
Message-ID: <96267.c716567586@nixpkgs.nixlore.dev>
In-Reply-To: <96267@nixpkgs.nixlore.dev>
References: <96267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96267#issuecomment-716567586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know but I'm not sure how it could?

No clue either.

> Does it compile without the patch?

Currently compiling... (Note to myself: only compile over night. PyPy takes forever to compile.)

After over 150 minutes:
```
installing
Traceback (most recent call last):
  File "<module>", line 1, in <module>
  File "/nix/store/cnidc5cq20f6p144i3yx8d9mlni99nax-pypy-7.3.1/pypy-c/lib-python/2.7/lib-tk/Tkinter.py", line 39, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
  File "/nix/store/cnidc5cq20f6p144i3yx8d9mlni99nax-pypy-7.3.1/pypy-c/lib_pypy/_tkinter/__init__.py", line 13, in <module>
    from .tklib_cffi import ffi as tkffi, lib as tklib
ImportError: No module named _tkinter.tklib_cffi
builder for '/nix/store/jmm16c1f1666p5i7v8xy22kdi29q0y03-pypy-7.3.1.drv' failed with exit code 1
error: build of '/nix/store/jmm16c1f1666p5i7v8xy22kdi29q0y03-pypy-7.3.1.drv' failed
```
