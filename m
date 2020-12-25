From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.djangoql: 0.14.2 -> 0.14.3
Date: Fri, 25 Dec 2020 19:23:55 +0000
Message-ID: <107566.c751283874@nixpkgs.nixlore.dev>
In-Reply-To: <107566@nixpkgs.nixlore.dev>
References: <107566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107566#issuecomment-751283874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107566` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.djangoql
- python38Packages.djangoql
- python39Packages.djangoql
```
      self._setup(name)                                                                                                                                                                         File "/nix/store/dg4wngc7phkh5bc1p9m4kj0x55ma4v0r-python3.9-Django-2.2.17/lib/python3.9/site-packages/django/conf/__init__.py", line 66, in _setup
      self._wrapped = Settings(settings_module)
    File "/nix/store/dg4wngc7phkh5bc1p9m4kj0x55ma4v0r-python3.9-Django-2.2.17/lib/python3.9/site-packages/django/conf/__init__.py", line 188, in __init__
      if zoneinfo_root.exists() and not zone_info_file.exists():
    File "/nix/store/dn5ydh6gagaxrksp8nl1dy67kh602xfh-python3-3.9.1/lib/python3.9/pathlib.py", line 1407, in exists
      self.stat()
    File "/nix/store/dn5ydh6gagaxrksp8nl1dy67kh602xfh-python3-3.9.1/lib/python3.9/pathlib.py", line 1221, in stat
      return self._accessor.stat(self)
  PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'
```
