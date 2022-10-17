From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.psygnal: 0.3.5 -> 0.5.0
Date: Mon, 17 Oct 2022 07:12:54 +0000
Message-ID: <196356.c1280393155@nixpkgs.nixlore.dev>
In-Reply-To: <196356@nixpkgs.nixlore.dev>
References: <196356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196356#issuecomment-1280393155
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196356` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- napari (python310Packages.napari)
- python310Packages.magicgui
- python310Packages.napari-npe2
- python310Packages.psygnal
- python39Packages.magicgui
- python39Packages.napari
- python39Packages.napari-npe2
- python39Packages.psygnal

Same runtime error as mentioned in one of the preceding updates:
```
./results/napari/bin/napari
Traceback (most recent call last):
  File "/nix/store/gnvi6vz5ninbvhr9b8966pwcm0950qp2-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/gnvi6vz5ninbvhr9b8966pwcm0950qp2-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/gnvi6vz5ninbvhr9b8966pwcm0950qp2-python3.9-numpy-1.23.3/lib/python3.9/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'
```
Didn't have time to see what this is
