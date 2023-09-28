From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: bump version 3.1.0
Date: Thu, 28 Sep 2023 21:10:42 +0000
Message-ID: <250845.c1740010535@nixpkgs.nixlore.dev>
In-Reply-To: <250845@nixpkgs.nixlore.dev>
References: <250845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250845#issuecomment-1740010535
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
zfs_replicate> Creating a wheel...
zfs_replicate> * Getting build dependencies for wheel...
zfs_replicate> 
zfs_replicate> Traceback (most recent call last):
zfs_replicate>   File "/nix/store/xzdyc2wd3nrdn28iyr1q5maqfgcr56gm-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_impl.py", line 321, in _call_hook
zfs_replicate>     raise BackendUnavailable(data.get('traceback', ''))
zfs_replicate> pyproject_hooks._impl.BackendUnavailable: Traceback (most recent call last):
zfs_replicate>   File "/nix/store/xzdyc2wd3nrdn28iyr1q5maqfgcr56gm-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages/pyproject_hooks/_in_process/_in_process.py", line 77, in _build_backend
zfs_replicate>     obj = import_module(mod_path)
zfs_replicate>   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
zfs_replicate>     return _bootstrap._gcd_import(name[level:], package, level)
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
zfs_replicate>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
zfs_replicate>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
zfs_replicate>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
zfs_replicate>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
zfs_replicate>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
zfs_replicate>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
zfs_replicate>   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
zfs_replicate> ModuleNotFoundError: No module named 'poetry'
zfs_replicate> 
zfs_replicate> ERROR Backend 'poetry.core.masonry.api' is not available.
```
Please try to build it. The command is `nix-build . -A zfs-replicate`
