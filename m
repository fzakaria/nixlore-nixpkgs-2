From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.3.5 -> 0.3.6
Date: Wed, 13 Apr 2022 19:58:01 +0000
Message-ID: <168452.c1098430322@nixpkgs.nixlore.dev>
In-Reply-To: <168452@nixpkgs.nixlore.dev>
References: <168452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168452#issuecomment-1098430322
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Let's see](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/327) (reminder: these runs are with `config.cudaSupport = true`)



```
E       AssertionError: CuSparseEfficiencyWarning not triggered
tests/sparse_test.py:473: AssertionError
=========================== short test summary info ============================
FAILED tests/sparse_test.py::cuSparseTest::test_coo_sorted_indices_gpu_lowerings
========== 1 failed, 14134 passed, 1452 skipped in 711.91s (0:11:51) ===========
```
