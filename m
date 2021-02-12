From: "fruit-in" <fruit-in@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package proxychains is broken
Date: Fri, 12 Feb 2021 18:00:18 +0000
Message-ID: <112929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112929
X-GitHub-Login: fruit-in
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Failed to build `pkgs.proxychains`.

**To Reproduce**
1. add `pkgs.proxychains` in `environment.systemPackages`
2. nixos-rebuild switch

**Expected behavior**
Build successful.

**Screenshots**
![](https://raw.githubusercontent.com/inpic/pic/pic/issues/nixpkgs/112929/build-proxychains.png)

**Additional context**
[My configuration.nix](https://github.com/fruit-in/my-little-configuration/blob/edd86666bd552fac277d9a9a9d1c2dc825132a9b/nixos/configuration.nix#L129)

**Notify maintainers**
@siraben

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 21.03pre269485.a58a0b5098f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112929
