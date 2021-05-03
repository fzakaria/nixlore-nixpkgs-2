From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.* creates internal packages
Date: Mon, 03 May 2021 22:24:45 +0000
Message-ID: <121631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121631
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`emacsPackages.eglot` depends on `emacsPackages.project` (which shouldn't exist in first place, as it's a package shipped with emacs itself).

`emacsPackages.project` got depublished, so an emacs with `eglot` currently fails to build

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A emacsPackages.eglot`

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121631
