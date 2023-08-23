From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapiti: 3.1.7 -> 3.1.8
Date: Wed, 23 Aug 2023 06:41:03 +0000
Message-ID: <250814.c1689369263@nixpkgs.nixlore.dev>
In-Reply-To: <250814@nixpkgs.nixlore.dev>
References: <250814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250814#issuecomment-1689369263
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250814` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- wapiti
- wapiti.dist

I get this with `nix-review`:
```bash
error: builder for '/nix/store/l2f6lnf8122xp8xg362dzi4rgjy1s96i-wapiti-3.1.8.drv' failed with exit code 1;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > ../../nix/store/xm0kn6advd10ygwd6014qp6lv7dv73kn-python3.10-arsenic-21.8/lib/python3.10/site-packages/arsenic/services.py:5
       >   /nix/store/xm0kn6advd10ygwd6014qp6lv7dv73kn-python3.10-arsenic-21.8/lib/python3.10/site-packages/arsenic/services.py:5: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
       >     from distutils.version import StrictVersion
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/attack/test_mod_log4shell.py::test_attack_unifi - AttributeError: 'ModuleLog4Shell' object has no attribute '_dns_host'
       > ========== 1 failed, 149 passed, 103 deselected, 1 warning in 30.08s ===========
```
