From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ripe-atlas-sagan: init at 1.3.1
Date: Tue, 25 Jan 2022 18:18:37 +0000
Message-ID: <155267.rc791998828@nixpkgs.nixlore.dev>
In-Reply-To: <155267.patch.19c8149641c9@nixpkgs.nixlore.dev>
References: <155267@nixpkgs.nixlore.dev> <155267.patch.19c8149641c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155267#discussion_r791998828
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    python-dateutil
> +    pytz
> +    cryptography
> +  ];
> +
> +  checkInputs = [
> +    nose
> +  ];

I get:
```
======================================================================
FAIL: tests.test_invalid_country_code
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/30bmb2mhbffj86swq6g9kw9vc8aqjgaz-python3.9-nose-1.3.7/lib/python3.9/site-packages/nose/case.py", line 19>
    self.test(*self.arg)
  File "/nix/store/30bmb2mhbffj86swq6g9kw9vc8aqjgaz-python3.9-nose-1.3.7/lib/python3.9/site-packages/nose/util.py", line 62>
    return func(*arg, **kw)
  File "/build/source/tests/ssl.py", line 414, in test_invalid_country_code
    assert(result.is_error)
AssertionError

----------------------------------------------------------------------
Ran 115 tests in 0.149s

FAILED (failures=1)
```
