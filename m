From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.sphinx-argparse missing
Date: Wed, 07 Oct 2020 10:59:26 +0000
Message-ID: <99945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99945
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
``python3Packages.sphinx-argparse`` has been incorrectly removed in master and release-20.09.
The ``development/python-modules/sphinx-argparse`` files still exist but are no longer referenced.

**To Reproduce**
```
> nix-shell -p python3Packages.sphinx-argparse
error: attribute 'sphinx-argparse' missing, at (string):1:94
```

**Expected behavior**
sphinx-argparse is available.

**Additional context**
This has been introduced with 6b23dc8f965652ad7d246ae01d95c1d77eac904d

**Notify maintainers**
@jonringer

**Metadata**

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.sphinx-argparse
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99945
