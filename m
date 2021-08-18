From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Export emacsPackages as emacs.pkgs
Date: Wed, 18 Aug 2021 16:33:20 +0000
Message-ID: <134672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134672
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The use of `emacsPackages` was deprecated in https://github.com/NixOS/nixpkgs/pull/107152:

> The previous versioned names emacsPackages have been moved to
> aliases.nix and are now considered deprecated in favour of emacs.pkgs.

Since https://github.com/NixOS/nixpkgs/pull/113713 emacs packages are again exported into `packages.json` but as `emacsPackages`.

Please find a solution so they are listed as `emacs.pkgs` to be consistend with documentation.

The file to change is https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/packages-config.nix.

cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134672
