From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.enaml: 0.15.0 -> 0.15.1
Date: Tue, 14 Jun 2022 13:26:32 +0000
Message-ID: <177638.r1005862976@nixpkgs.nixlore.dev>
In-Reply-To: <177638@nixpkgs.nixlore.dev>
References: <177638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177638#pullrequestreview-1005862976
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With this change inkcut not longer starts
```
2022-06-14 15:26:00,052 | INFO    | inkcut | Qt: 5.15.3 Api:
2022-06-14 15:26:00,052 | INFO    | inkcut | ========================================
2022-06-14 15:26:00,061 | ERROR   | inkcut | Traceback (most recent call last):
  File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import Atom, AtomMeta, MissingMemberWarning, observe, set_default
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/atom.py", line 27, in <module>
    from .annotation_utils import generate_members_from_cls_namespace
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/annotation_utils.py", line 11, in <module>
    from .catom import Member
ModuleNotFoundError: No module named 'atom.catom'

Traceback (most recent call last):
  File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/bin/.inkcut-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import Atom, AtomMeta, MissingMemberWarning, observe, set_default
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/atom.py", line 27, in <module>
    from .annotation_utils import generate_members_from_cls_namespace
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/annotation_utils.py", line 11, in <module>
    from .catom import Member
ModuleNotFoundError: No module named 'atom.catom'
```
