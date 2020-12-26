From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken override function with callPackagesWith
Date: Sat, 26 Dec 2020 09:09:27 +0000
Message-ID: <107614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107614
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Derivations of an attribute set configured with `lib.callPackagesWith` have an empty override function.
The attribute set itself has no override function.

A working override function is needed to propagate overlay changes to the packages.

**To Reproduce**
The package set `vdrPlugins` which is configured with `callPackages` has no override function.
The package `vdrPlugins.xinelibout` which is configured with `callPacakge` has an empty override function.

**Expected behavior**
The override function should be the same as for `lib.callPackageWith`.

**To be discussed workaround**
Use `lib.callPackageWith` instead of `lib.callPackagesWith`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107614
