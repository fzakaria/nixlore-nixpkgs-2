From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.enaml: 0.15.0 -> 0.15.1
Date: Tue, 14 Jun 2022 13:32:43 +0000
Message-ID: <177638.c1155193461@nixpkgs.nixlore.dev>
In-Reply-To: <177638@nixpkgs.nixlore.dev>
References: <177638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177638#issuecomment-1155193461
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, it's mixing python 3.9 and 3.10 stuff... somebody please review #173143?
```
File "/nix/store/3zgxps5m1xg3l3wp1kvs4i2nn8vk70dp-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/1xz9fqvpvmdvzjmddc0pvd5hidpz75ip-python3.10-atom-0.8.1/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import Atom, AtomMeta, MissingMemberWarning, observe, set_default
```
