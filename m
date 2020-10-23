From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Cocoa to propagatedBuildInputs for tk
Date: Fri, 23 Oct 2020 14:55:21 +0000
Message-ID: <96267.c715392794@nixpkgs.nixlore.dev>
In-Reply-To: <96267@nixpkgs.nixlore.dev>
References: <96267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96267#issuecomment-715392794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently building this PR and got two unrelated build failures so far and this one:
```
builder for '/nix/store/ij3lr4jhc67zbmh3h7ni1plm21lhbsk2-pypy-7.3.1.drv' failed with exit code 1; last 10 log lines:
  [Timer] ===========================================
  [Timer] Total:                         --- 8311.6 s
  installing
  Traceback (most recent call last):
    File "<module>", line 1, in <module>
    File "/nix/store/4iq67wyg2pb1s1zy6j6ny9qrvphmmhpn-pypy-7.3.1/pypy-c/lib-python/2.7/lib-tk/Tkinter.py", line 39, in <module>
      import _tkinter # If this fails your Python may not be configured for Tk
    File "/nix/store/4iq67wyg2pb1s1zy6j6ny9qrvphmmhpn-pypy-7.3.1/pypy-c/lib_pypy/_tkinter/__init__.py", line 13, in <module>
      from .tklib_cffi import ffi as tkffi, lib as tklib
  ImportError: No module named _tkinter.tklib_cffi`
```
I am not sure if this is related to this PR or not. Do you have any idea?
