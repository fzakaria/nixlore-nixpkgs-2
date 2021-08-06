From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.envisage: unbreak package by adding setuptools dependency
Date: Fri, 06 Aug 2021 18:27:39 +0000
Message-ID: <132919.c894441461@nixpkgs.nixlore.dev>
In-Reply-To: <132919@nixpkgs.nixlore.dev>
References: <132919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132919#issuecomment-894441461
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ python3 -c 'import envisage.api'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/vn0jw817b278ycjq8vy53bnvcv7cqhq5-python3-3.9.6-env/lib/python3.9/site-packages/envisage/api.py", line 71, in <module>
    from .egg_plugin_manager import EggPluginManager
  File "/nix/store/vn0jw817b278ycjq8vy53bnvcv7cqhq5-python3-3.9.6-env/lib/python3.9/site-packages/envisage/egg_plugin_manager.py", line 18, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
@FRidh
