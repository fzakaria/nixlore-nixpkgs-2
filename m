From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest does not build on python310
Date: Sat, 24 Apr 2021 10:20:47 +0000
Message-ID: <116948.c826070730@nixpkgs.nixlore.dev>
In-Reply-To: <116948@nixpkgs.nixlore.dev>
References: <116948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116948#issuecomment-826070730
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is again not working for me:

```
$ nix build github:NixOS/nixpkgs/master#legacyPackages.x86_64-linux.python310.pkgs.pytest
---------------------------------------------- nix
builder for '/nix/store/5nbrhihmkxv6c1pia1bsm09przpphd1j-python3.10-pytest-6.2.2.drv' failed with exit code 1; last 10 log lines:
                    "removal in Python 3.12. Use setuptools or check "
                    "PEP 632 for potential alternatives",
                    DeprecationWarning)
  E   DeprecationWarning: The distutils package deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
  
  /nix/store/1qs4qz6l72y85g43f1mic6sqm2vycbkn-python3-3.10.0a5/lib/python3.10/distutils/__init__.py:16: DeprecationWarning
  =========================== short test summary info ============================
  FAILED testing/test_config.py::TestParseIni::test_missing_required_plugins[2-missing]
  !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
  ===== 1 failed, 1436 passed, 23 skipped, 1 deselected, 5 xfailed in 53.42s =====
```
