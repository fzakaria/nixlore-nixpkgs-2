From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonfield: init at 3.1.0
Date: Fri, 25 Dec 2020 02:42:19 +0000
Message-ID: <107536.c751153285@nixpkgs.nixlore.dev>
In-Reply-To: <107536@nixpkgs.nixlore.dev>
References: <107536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107536#issuecomment-751153285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107536` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.jsonfield
- python38Packages.jsonfield
- python39Packages.jsonfield
```
  File "/nix/store/kq4r0xn7ia8alvv0v1bp0dac0mvnjddf-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 208, in _multicall
    return outcome.get_result()
  File "/nix/store/kq4r0xn7ia8alvv0v1bp0dac0mvnjddf-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/kq4r0xn7ia8alvv0v1bp0dac0mvnjddf-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/4qm4lh6iv2pkrsh8lmwkjjvqvr3ivv84-python3.8-pytest-django-4.1.0/lib/python3.8/site-packages/pytest_django/plugin.py", line 320, in pytest_load_initial_conftests
    dj_settings.DATABASES
  File "/nix/store/72qx63lh6h0l56izan1lvc4px0mqrsdp-python3.8-Django-2.2.17/lib/python3.8/site-packages/django/conf/__init__.py", line 79, in __getattr__
    self._setup(name)
  File "/nix/store/72qx63lh6h0l56izan1lvc4px0mqrsdp-python3.8-Django-2.2.17/lib/python3.8/site-packages/django/conf/__init__.py", line 66, in _setup
    self._wrapped = Settings(settings_module)
  File "/nix/store/72qx63lh6h0l56izan1lvc4px0mqrsdp-python3.8-Django-2.2.17/lib/python3.8/site-packages/django/conf/__init__.py", line 188, in __init__
    if zoneinfo_root.exists() and not zone_info_file.exists():
  File "/nix/store/v3qi2n1cb9bj8h3076p3rz5fg0kpzz53-python3-3.8.6/lib/python3.8/pathlib.py", line 1391, in exists
    self.stat()
  File "/nix/store/v3qi2n1cb9bj8h3076p3rz5fg0kpzz53-python3-3.8.6/lib/python3.8/pathlib.py", line 1197, in stat
    return self._accessor.stat(self)
PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'
```
