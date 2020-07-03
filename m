From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sparse: fix tests
Date: Fri, 03 Jul 2020 19:45:41 +0000
Message-ID: <92216.c653662270@nixpkgs.nixlore.dev>
In-Reply-To: <92216@nixpkgs.nixlore.dev>
References: <92216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92216#issuecomment-653662270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
______________ ERROR collecting sparse/tests/test_dask_interop.py ______________
sparse/tests/test_dask_interop.py:1: in <module>
    from dask.base import tokenize
E   ModuleNotFoundError: No module named 'dask'
______________ ERROR collecting sparse/tests/test_dask_interop.py ______________
ImportError while importing test module '/build/sparse-0.10.0/sparse/tests/test_dask_interop.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
sparse/tests/test_dask_interop.py:1: in <module>
    from dask.base import tokenize
E   ModuleNotFoundError: No module named 'dask'
=========================== short test summary info ============================
ERROR sparse/tests/test_dask_interop.py - ModuleNotFoundError: No module name...
ERROR sparse/tests/test_dask_interop.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 11.42s ==============================
```
