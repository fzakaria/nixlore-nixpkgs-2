From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorent trayicon doesn't show correctly on sway
Date: Thu, 27 Aug 2020 16:12:30 +0000
Message-ID: <96482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96482
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm using swaywm and when I have qbittorent opened I get a default looking trayicon instead of what it supposed to be.

**To Reproduce**
Steps to reproduce the behavior:
1. Start qbittorent.

**Expected behavior**
Qbittorent icon appears.

**Screenshots**
[Pic here](https://imgur.com/QEANb4K). The right icon belongs to qbittorent.

**Notify maintainers**
@Anton-Latukha

**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.17, NixOS, 20.03.2849.feff2fa6659 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2849.feff2fa6659, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96482
