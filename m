From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etesync-dav: update dependencies
Date: Tue, 22 Nov 2022 14:56:20 +0000
Message-ID: <202351.c1323807961@nixpkgs.nixlore.dev>
In-Reply-To: <202351@nixpkgs.nixlore.dev>
References: <202351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202351#issuecomment-1323807961
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/lkjbivn4v4fmkrc9xg7i1m0s18kmm5rb-etesync-dav-0.32.1/bin/.etesync-dav-wrapped", line 11, in <module>
    from etesync_dav.manage import Manager
  File "/nix/store/lkjbivn4v4fmkrc9xg7i1m0s18kmm5rb-etesync-dav-0.32.1/lib/python3.10/site-packages/etesync_dav/manage.py", line 22, in <module>
    import etebase as Etebase
  File "/nix/store/q0frbgp8ll6nnvi08s9rdhzivqzdn47n-python3.9-etebase-0.31.5/lib/python3.9/site-packages/etebase/__init__.py", line 6, in <module>
    from .etebase_python import CollectionAccessLevel, PrefetchOption, Utils  # noqa
ModuleNotFoundError: No module named 'etebase.etebase_python'
```
If I build this locally with `nix-shell -p etesync-dav -I nixpkgs=.` it works as expected. With `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` the above error occurs.
