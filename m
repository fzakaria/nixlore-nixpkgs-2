From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Thu, 28 Sep 2023 00:13:17 +0000
Message-ID: <257714.r1647717594@nixpkgs.nixlore.dev>
In-Reply-To: <257714@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#pullrequestreview-1647717594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
  File "/nix/store/3k7is7nc2xbav8a48vx7arad522d8czx-python3-3.11.4/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/8fzvf02njicbjy4n2gpnsjm6swqy4xd2-python3.11-pytest-postgresql-5.0.0/lib/python3.11/site-packages/pytest_postgresql/factories/__init__.py", line 20, in <module>
    from pytest_postgresql.factories.client import postgresql
  File "/nix/store/8fzvf02njicbjy4n2gpnsjm6swqy4xd2-python3.11-pytest-postgresql-5.0.0/lib/python3.11/site-packages/pytest_postgresql/factories/client.py", line 26, in <module>
    from pytest_postgresql.executor import PostgreSQLExecutor
  File "/nix/store/8fzvf02njicbjy4n2gpnsjm6swqy4xd2-python3.11-pytest-postgresql-5.0.0/lib/python3.11/site-packages/pytest_postgresql/executor.py", line 31, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
