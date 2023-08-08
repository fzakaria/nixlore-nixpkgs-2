From: "xaerru" <xaerru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling hardware.opengl crashes xorg with bus error
Date: Tue, 08 Aug 2023 08:39:50 +0000
Message-ID: <247893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247893
X-GitHub-Login: xaerru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating the flake(after a long time) and rebooting. startx crashed. But after disabling `hardware.opengl` it didn't crash. But I want it to work with opengl because I use alacritty.  

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `hardware.opengl`
2. Reboot
3. startx

### Expected behavior
Should not crash with opengl enabled.

### Additional context
Xorg.0.log: https://pastebin.com/bJ1mDZjv
hardware.opengl config: https://pastebin.com/29nYs8UY

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(xaerru): `"nixos-22.11"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247893
