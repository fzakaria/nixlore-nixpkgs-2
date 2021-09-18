From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.sqlalchemy-continuum fails build/tests: = 1 failed, 9 passed, ...
Date: Sat, 18 Sep 2021 09:36:47 +0000
Message-ID: <138390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138390
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.sqlalchemy-continuum` fails to build as: https://hydra.nixos.org/build/153101820

```
= 1 failed, 9 passed, 91 skipped, 3702 warnings, 651 errors in 145.33s (0:02:25) =
```

All sorts of attribute access errors.

### Notify maintainers

Looks like there is no maintainer.  `python39Packages.ihatemoney` seems to be the only user. Adding @symphorien 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.sqlalchemy-continuum
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138390
