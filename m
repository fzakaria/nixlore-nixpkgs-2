From: "lcnbr" <lcnbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Wed, 26 Jul 2023 11:14:30 +0000
Message-ID: <220465.c1651576316@nixpkgs.nixlore.dev>
In-Reply-To: <220465@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#issuecomment-1651576316
X-GitHub-Login: lcnbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this package is actually quite usefull. I needed to convert a DjVu to pdf but with it still being searchable. However I tried using this pull request and got the following error:
```error: builder for '/nix/store/pway6xjixbbqxsgk88k2yqmxsm9dk1rb-python3.9-python-djvulibre-unstable-2023-04-12.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/source/tests/test_sexpr.py", line 24, in <module>
       >     from djvu.sexpr import (
       > ModuleNotFoundError: No module named 'djvu.sexpr'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 3 tests in 0.000s
       >
       > FAILED (errors=3)
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
```
