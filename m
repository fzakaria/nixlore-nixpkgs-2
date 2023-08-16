From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscf: 2.2.0 -> 2.3.0
Date: Wed, 16 Aug 2023 22:11:06 +0000
Message-ID: <249541.c1681334575@nixpkgs.nixlore.dev>
In-Reply-To: <249541@nixpkgs.nixlore.dev>
References: <249541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249541#issuecomment-1681334575
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a test failing:
```
======================================================================
FAIL: test_nosymm_sa4_newton (test_h2o.KnownValues)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/pyscf/mcscf/test/test_h2o.py", line 73, in test_nosymm_sa4_newton
    self.assertAlmostEqual (mc.e_tot, mc_ref.e_tot, 8)
AssertionError: -75.76275456450493 != -75.76275462727395 within 8 places (6.27690184273888e-08 difference)
```
