From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Tue, 07 Sep 2021 23:46:47 +0000
Message-ID: <136976.c914702166@nixpkgs.nixlore.dev>
In-Reply-To: <136976@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#issuecomment-914702166
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the test that appears to be failing
```
test_getitem_cache (tests.test_dotty_cache.TestDottyCache) ... FAIL

======================================================================
FAIL: test_getitem_cache (tests.test_dotty_cache.TestDottyCache)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/qmk_dotty_dict-1.3.0.post1/tests/test_dotty_cache.py", line 14, in test_getitem_cache
    self.assertEqual(dot.__getitem__.cache_info().hits, 9)
AssertionError: 10 != 9
```
