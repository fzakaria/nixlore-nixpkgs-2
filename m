From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.103 -> 0.105
Date: Sun, 28 Aug 2022 12:51:31 +0000
Message-ID: <183669.c1229450919@nixpkgs.nixlore.dev>
In-Reply-To: <183669@nixpkgs.nixlore.dev>
References: <183669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183669#issuecomment-1229450919
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to run
```
[nix-shell:~/.cache/nixpkgs-review/pr-183669]$ ./results/netplan/bin/netplan 
Traceback (most recent call last):
  File "/home/onny/.cache/nixpkgs-review/pr-183669/./results/netplan/bin/netplan", line 20, in <module>
    from netplan import Netplan
  File "/nix/store/mqk4sa983y6b9icj8ibymdxhy42pvkn3-netplan-0.105/share/netplan/netplan/__init__.py", line 18, in <module>
    from netplan.cli.core import Netplan
  File "/nix/store/mqk4sa983y6b9icj8ibymdxhy42pvkn3-netplan-0.105/share/netplan/netplan/cli/core.py", line 24, in <module>
    import netplan.cli.utils as utils
  File "/nix/store/mqk4sa983y6b9icj8ibymdxhy42pvkn3-netplan-0.105/share/netplan/netplan/cli/utils.py", line 27, in <module>
    import netplan.libnetplan as np
  File "/nix/store/mqk4sa983y6b9icj8ibymdxhy42pvkn3-netplan-0.105/share/netplan/netplan/libnetplan.py", line 47, in <module>
    lib = ctypes.CDLL(ctypes.util.find_library('netplan'))
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/ctypes/__init__.py", line 374, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: libnetplan.so.0.0: cannot open shared object file: No such file or directory
```
