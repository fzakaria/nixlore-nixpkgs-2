From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.dask-ml: 1.6.0 -> 1.7.0
Date: Fri, 27 Nov 2020 02:30:45 +0000
Message-ID: <100772.c734558299@nixpkgs.nixlore.dev>
In-Reply-To: <100772@nixpkgs.nixlore.dev>
References: <100772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100772#issuecomment-734558299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 100772` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.dask-ml
- python38Packages.dask-ml
```
Check whether the following modules can be imported: dask_ml dask_ml.naive_bayes dask_ml.wrappers dask_ml.utils
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 783, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/vjvavkpj7hvwfhp94pyia336zlprawh5-python3.8-dask-ml-1.7.0/lib/python3.8/site-packages/dask_ml/__init__.py", line 4, in <module>
    from dask_ml.model_selection import _normalize
  File "/nix/store/vjvavkpj7hvwfhp94pyia336zlprawh5-python3.8-dask-ml-1.7.0/lib/python3.8/site-packages/dask_ml/model_selection/__init__.py", line 6, in <module>
    from ._hyperband import HyperbandSearchCV
  File "/nix/store/vjvavkpj7hvwfhp94pyia336zlprawh5-python3.8-dask-ml-1.7.0/lib/python3.8/site-packages/dask_ml/model_selection/_hyperband.py", line 12, in <module>
    from ._incremental import BaseIncrementalSearchCV
  File "/nix/store/vjvavkpj7hvwfhp94pyia336zlprawh5-python3.8-dask-ml-1.7.0/lib/python3.8/site-packages/dask_ml/model_selection/_incremental.py", line 15, in <module>
    import dask.dataframe as dd
  File "/nix/store/s5hxqfp1nj5wbqajizxiimkwiz8c5rir-python3.8-dask-2.25.0/lib/python3.8/site-packages/dask/dataframe/__init__.py", line 13, in <module>
    from .io import (
  File "/nix/store/s5hxqfp1nj5wbqajizxiimkwiz8c5rir-python3.8-dask-2.25.0/lib/python3.8/site-packages/dask/dataframe/io/__init__.py", line 13, in <module>
    from .csv import read_csv, to_csv, read_table, read_fwf
  File "/nix/store/s5hxqfp1nj5wbqajizxiimkwiz8c5rir-python3.8-dask-2.25.0/lib/python3.8/site-packages/dask/dataframe/io/csv.py", line 387, in <module>
    AUTO_BLOCKSIZE = auto_blocksize(TOTAL_MEM, CPU_COUNT)
  File "/nix/store/s5hxqfp1nj5wbqajizxiimkwiz8c5rir-python3.8-dask-2.25.0/lib/python3.8/site-packages/dask/dataframe/io/csv.py", line 377, in auto_blocksize
    blocksize = int(total_memory // cpu_count / memory_factor)
TypeError: unsupported operand type(s) for //: 'int' and 'NoneType'
```
