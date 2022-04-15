From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gsd: 2.5.1 -> 2.5.2
Date: Fri, 15 Apr 2022 23:44:14 +0000
Message-ID: <168798.c1100472714@nixpkgs.nixlore.dev>
In-Reply-To: <168798@nixpkgs.nixlore.dev>
References: <168798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168798#issuecomment-1100472714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./results/python310Packages.gsd/bin/gsd 
Traceback (most recent call last):
  File "/nix/store/wjbbv5qzda0amff05q5aw8k7xmsk90bl-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/__init__.py", line 22, in <module>
    from . import multiarray
  File "/nix/store/wjbbv5qzda0amff05q5aw8k7xmsk90bl-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/multiarray.py", line 12, in <module>
    from . import overrides
  File "/nix/store/wjbbv5qzda0amff05q5aw8k7xmsk90bl-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/overrides.py", line 7, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/b02maw97z12qxyyaz94b0q706p5sgzqd-python3.10-gsd-2.5.2/bin/.gsd-wrapped", line 6, in <module>
    from gsd.__main__ import main
  File "/nix/store/5gy16hadpr1gjxji3gnfl9rqgsh0ry6i-python3.9-gsd-2.5.2/lib/python3.9/site-packages/gsd/__main__.py", line 32, in <module>
    from .hoomd import open as hoomd_open
  File "/nix/store/5gy16hadpr1gjxji3gnfl9rqgsh0ry6i-python3.9-gsd-2.5.2/lib/python3.9/site-packages/gsd/hoomd.py", line 20, in <module>
    import numpy
  File "/nix/store/wjbbv5qzda0amff05q5aw8k7xmsk90bl-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/__init__.py", line 150, in <module>
    from . import core
  File "/nix/store/wjbbv5qzda0amff05q5aw8k7xmsk90bl-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/__init__.py", line 48, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/8kbgr8p3av1fvpp4bvpyqssdqzg5l1k9-python3-3.10.3/bin/python3.10"
  * The NumPy version is: "1.21.5"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
