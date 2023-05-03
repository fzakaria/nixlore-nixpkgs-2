From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 1.2.0 -> 1.2.1
Date: Wed, 03 May 2023 19:29:38 +0000
Message-ID: <229603.c1533591287@nixpkgs.nixlore.dev>
In-Reply-To: <229603@nixpkgs.nixlore.dev>
References: <229603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229603#issuecomment-1533591287
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/main.py", line 22, in <module>
    from init import *  # noqa E402
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/init.py", line 183, in <module>
    from app.announcements import get_announcements_to_file
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/app/announcements.py", line 13, in <module>
    from app.get_providers import get_enabled_providers
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/app/get_providers.py", line 8, in <module>
    import subliminal_patch
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/../libs/subliminal_patch/__init__.py", line 8, in <module>
    from .providers import Provider
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/../libs/subliminal_patch/providers/__init__.py", line 72, in <module>
    mod = importlib.import_module("subliminal_patch.providers.%s" % module_name.lower())
  File "/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/fmfb7xkijyfvzdvi1d6dds86k40bz41j-bazarr-1.2.1/share/bazarr/bazarr/../libs/subliminal_patch/providers/zimuku.py", line 10, in <module>
    from PIL import Image
ModuleNotFoundError: No module named 'PIL'
Bazarr exited.
```
