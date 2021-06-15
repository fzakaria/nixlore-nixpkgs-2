From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Random crashes while using Cardboard
Date: Tue, 15 Jun 2021 03:06:57 +0000
Message-ID: <126905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126905
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using Cardboard window manager, the manager hangs randomly. I can't use the keyboard, mouse or whatever to recover. 

On the other hand, the system can still be used, only the graphics hang; I have accessed my machine via SSH and it worked OK - allowing me to `pkill cardboard`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install and use cardboard
2. Wait. (Sometimes playing Youtube videos trigger this bad behaviour)

**Expected behavior**
A stable system without hangs

**Additional context**

My dmesg: https://pastebin.com/Ucbt90rk

Similar reports: 
- https://bbs.archlinux.org/viewtopic.php?id=266358
- https://launchpadlibrarian.net/538596683/dmesg-3.log
- https://forum.manjaro.org/t/system-freezes-randomly/62509/3


**Notify maintainers**

@AndersonTorres - ups, it is myself!

But this can be a bug in the AMD drivers

**Metadata**

[anderson@hendrix:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q2bh089frm32ys4gx104gc2c3p96b647-nix-info
copying path '/nix/store/q2bh089frm32ys4gx104gc2c3p96b647-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.20210614.8db24de (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.03pre243434.e0759a49733, nixos-20.03-20.03.2964.252bfe01075, nixos-unstable-21.03pre243434.e0759a49733"`
 - channels(anderson): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.cardboard
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126905
