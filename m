From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: archivy fails to run
Date: Sat, 17 Jul 2021 15:01:43 +0000
Message-ID: <130460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130460
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[milan@nixos-t14s:~]$ nix-shell -p archivy

[nix-shell:~]$ archivy init
Traceback (most recent call last):
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/bin/.archivy-wrapped", line 6, in <module>
    from archivy.cli import cli
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/__init__.py", line 11, in <module>
    from archivy.api import api_bp
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/api.py", line 8, in <module>
    from archivy.models import DataObj, User
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/models.py", line 2, in <module>
    from pkg_resources import require
ModuleNotFoundError: No module named 'pkg_resources'
```
Looks like it is missing python3Packages.setuptools...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130460
