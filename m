From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Thu, 11 Aug 2022 21:04:21 +0000
Message-ID: <183086.c1212490668@nixpkgs.nixlore.dev>
In-Reply-To: <183086@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#issuecomment-1212490668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
============================= test session starts ==============================
platform linux -- Python 3.10.5, pytest-7.1.2, pluggy-1.0.0
rootdir: /build/source, configfile: setup.cfg, testpaths: tests
plugins: pypi-0.1.1
collected 0 items / 1 error                                                    
==================================== ERRORS ====================================
________________________ ERROR collecting test session _________________________
/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
<frozen importlib._bootstrap>:1050: in _gcd_import
    ???
<frozen importlib._bootstrap>:1027: in _find_and_load
    ???
<frozen importlib._bootstrap>:1006: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:688: in _load_unlocked
    ???
/nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/assertion/rewrite.py:168: in exec_module
    exec(co, module.__dict__)
tests/integration/conftest.py:101: in <module>
    prepare_fixtures(os.path.join(PYPI_VENDOR_DIR, "fixtures"))
/nix/store/9wq3lyv2aprrh8ml8ac4ghd4pfm7w4j2-python3.10-pytest-pypi-2022.7.24/lib/python3.10/site-packages/pytest_pypi/app.py:123: in prepare_fixtures
    raise ValueError(f"{path} is not a directory!")
E   ValueError: /build/source/tests/pypi/fixtures is not a directory!
=============================== warnings summary ===============================
../../nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252
  /nix/store/xz8645jq7fkz3d7hrxd80854iscj6d8a-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252: PytestConfigWarning: Unknown config option: plugins
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR  - ValueError: /build/source/tests/pypi/fixtures is not a directory!
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.20s ==========================
error: builder for '/nix/store/1jpm7k8pyj6ljjb66skf7iblsqvh2zfy-python3.10-pipenv-2022.7.24.drv' failed with exit code 2;
```
