From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Tue, 12 Sep 2023 14:34:48 +0000
Message-ID: <254751.rc1323142677@nixpkgs.nixlore.dev>
In-Reply-To: <254751.patch.fa18572934c3@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev> <254751.patch.fa18572934c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#discussion_r1323142677
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -23,7 +25,10 @@ buildPythonPackage {
>      ipykernel
>      ipyparallel
>      nose

```suggestion
```
nose is an obsolete package and we don't need it anymore.
```
ipykernel/tests/utils.py:154: in new_kernel
    import nose
/nix/store/gswp9km1wzj1lrlwcjp2qvixzqicf6xr-python3.10-nose-1.3.7/lib/python3.10/site-packages/nose/__init__.py:1: in <module>
    from nose.core import collector, main, run, run_exit, runmodule
/nix/store/gswp9km1wzj1lrlwcjp2qvixzqicf6xr-python3.10-nose-1.3.7/lib/python3.10/site-packages/nose/core.py:11: in <module>
    from nose.config import Config, all_config_files
/nix/store/gswp9km1wzj1lrlwcjp2qvixzqicf6xr-python3.10-nose-1.3.7/lib/python3.10/site-packages/nose/config.py:9: in <module>
    from nose.plugins.manager import NoPlugins
/nix/store/gswp9km1wzj1lrlwcjp2qvixzqicf6xr-python3.10-nose-1.3.7/lib/python3.10/site-packages/nose/plugins/__init__.py:185: in <module>
    from nose.plugins.manager import *
/nix/store/gswp9km1wzj1lrlwcjp2qvixzqicf6xr-python3.10-nose-1.3.7/lib/python3.10/site-packages/nose/plugins/manager.py:418: in <module>
    import pkg_resources
```
