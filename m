From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazarr doesn't start: no module named 'pkgs_resources'
Date: Sat, 26 Aug 2023 12:24:18 +0000
Message-ID: <251588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251588
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Bazarr doesn't start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run 'nixpkgs/nixos-unstable#bazarr'

### Expected behavior

Bazarr starts and work

### Stacktrace
```
Bazarr starting...
Traceback (most recent call last):
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/main.py", line 20, in <module>
    from app.check_update import apply_update, check_releases, check_if_new_update  # noqa E402
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/app/check_update.py", line 14, in <module>
    from .config import settings
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/app/config.py", line 8, in <module>
    from subliminal.cache import region
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/../libs/subliminal/__init__.py", line 12, in <module>
    from .core import (AsyncProviderPool, ProviderPool, check_video, download_best_subtitles, download_subtitles,
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/../libs/subliminal/core.py", line 29, in <module>
    from babelfish import Language, LanguageReverseError
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/../libs/babelfish/__init__.py", line 14, in <module>
    from .converters import (LanguageConverter, LanguageReverseConverter, LanguageEquivalenceConverter, CountryConverter,
  File "/nix/store/70bbkyb1lm2sgqaz3b2r6wwz6ny4h619-bazarr-1.2.4/share/bazarr/bazarr/../libs/babelfish/converters/__init__.py", line 5, in <module>
    from pkg_resources import iter_entry_points, EntryPoint
ModuleNotFoundError: No module named 'pkg_resources'
Bazarr exited.
```
### Notify maintainers

@d-xo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251588
