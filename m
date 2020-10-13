From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disabling gdm.autoSuspend still auto suspends
Date: Tue, 13 Oct 2020 07:30:22 +0000
Message-ID: <100390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100390
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It seems you can't disable GDM's auto suspend behaviour. Disable `gdm.autoSuspend` has no effect.

**To Reproduce**
1. Set `gdm.autoSuspend = false`
1. Your laptop will auto suspend after timeout

**Expected behavior**
Suppress auto suspend.

**Additional context**
Follow up from https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-636186499

**Notify maintainers**
@NixOS/gnome 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.0, NixOS, 21.03pre246062.420f89ceb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos, home-manager, nixos-hardware, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100390
