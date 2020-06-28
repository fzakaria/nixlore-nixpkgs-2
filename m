From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpy: add missing dependency
Date: Sun, 28 Jun 2020 23:44:40 +0000
Message-ID: <90598.c650838740@nixpkgs.nixlore.dev>
In-Reply-To: <90598@nixpkgs.nixlore.dev>
References: <90598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90598#issuecomment-650838740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[16:43:50] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-shell -p "with import ./. {}; python3Packages.simpy"

[nix-shell:/home/jon/projects/nixpkgs]$ python
Python 3.8.3 (default, May 13 2020, 19:59:26)
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import simpy
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/bs3ld6xhn0s8nmai93wnw55simisir33-python3.8-simpy-4.0.1/lib/python3.8/site-packages/simpy/__init__.py", line 11, in <module>
    from pkg_resources import get_distribution
ModuleNotFoundError: No module named 'pkg_resources'
```
