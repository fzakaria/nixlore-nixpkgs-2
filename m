From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: critical error with yubikey 2fa system decryption
Date: Sat, 13 May 2023 09:02:58 +0000
Message-ID: <231633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231633
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos with yubikey 2fa encryption as explained in unofficial [nixos wiki.](https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS)

2. Change keymap setting like with option: i18n.defaultLocale.

### Expected behavior
Being able to unlock the device without error

### Additional context
The problem is that if the option is changed the keymap gets changed in phase 1 boot and thereby the wrong password gets passed to the yubikey and can't get unlocked, needing an external bootable medium to fix it.

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.3955.7449971a3ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231633
