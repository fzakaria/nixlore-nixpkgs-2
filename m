From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd build broken, permission error in meson-install
Date: Tue, 10 Nov 2020 23:45:57 +0000
Message-ID: <103365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103365
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Describe the bug**
fwupd (v1.5.1) does not build on the latest nixos-unstable-small channel.

Fails on meson-install with a permission error.

[Build log](https://github.com/NixOS/nixpkgs/files/5520806/fwupd.log)

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build --no-out-link -E 'with import <nixpkgs> { }; fwupd'`

**Expected behavior**
The package builds

**Additional context**
This is blocking rebuilds because gnome-software depends on fwupd.

**Notify maintainers**
@jtojnar

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-rc1, NixOS, 21.03pre250043.f38d5cf727d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251600.4b5c6c8a58a, home-manager"`
 - channels(anna): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fwupd
# a list of nixos modules affected by the problem
module: fwupd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103365
