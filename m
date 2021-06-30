From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fontmath: 0.7.0 -> 0.8.0
Date: Wed, 30 Jun 2021 19:43:27 +0000
Message-ID: <128763.c871678505@nixpkgs.nixlore.dev>
In-Reply-To: <128763@nixpkgs.nixlore.dev>
References: <128763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128763#issuecomment-871678505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind rebasing on top of `python-unstable`?
```
builder for '/nix/store/y4asdnw62vvxcfsxfgrnynhdyf1hxmci-python3.9-Faker-6.6.3.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/37mfsqv7yqdikbkhy76iczlxp7nkpfqs-python3.9-Faker-6.6.3/lib/python3.9/site-packages/faker/utils/loading.py", line 35, in <listcomp>
      return [name for _, name, is_pkg in pkgutil.iter_modules([path]) if is_pkg]
    File "/nix/store/9qcqx6s645q8hri8i4ygj2s429w3nqw8-python3-3.9.5/lib/python3.9/pkgutil.py", line 130, in iter_modules
      for i in importers:
    File "/nix/store/9qcqx6s645q8hri8i4ygj2s429w3nqw8-python3-3.9.5/lib/python3.9/pkgutil.py", line 420, in get_importer
      importer = path_hook(path_item)
    File "<frozen importlib._bootstrap_external>", line 1601, in path_hook_for_FileFinder
    File "<frozen importlib._bootstrap_external>", line 1476, in __init__
    File "<frozen importlib._bootstrap_external>", line 177, in _path_isabs
  AttributeError: 'PosixPath' object has no attribute 'startswith'
```
should be fixed.
