From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward: 1.0.2 -> 1.1.2
Date: Mon, 22 Feb 2021 01:38:57 +0000
Message-ID: <113953.c782981964@nixpkgs.nixlore.dev>
In-Reply-To: <113953@nixpkgs.nixlore.dev>
References: <113953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113953#issuecomment-782981964
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl can you have a look? It seem to build in their CI with python 3.9.

```
builder for '/nix/store/yiafg1glbw6mn5f3m99hsjwljmf76jgw-python3.9-awkward-1.1.2.drv' failed with exit code 1; last 10 log lines:
  E               def f1(array):
  E                   return 0 in array, 3 in array, 4 in array
  E                   ^
  
  /nix/store/nvafxrdxn8zmicmhxqfsc4nm8icl6g99-python3.9-numba-0.51.2/lib/python3.9/site-packages/numba/core/utils.py:80: UnsupportedError
  =========================== short test summary info ============================
  FAILED tests/test_0290-bug-fixes-for-hats.py::test_unmasked - numba.core.erro...
  FAILED tests/test_0290-bug-fixes-for-hats.py::test_indexedoption - numba.core...
  FAILED tests/test_0494-numba-array-contains.py::test_numba - numba.core.error...
  ================== 3 failed, 652 passed, 18 skipped in 28.29s ==================
```
