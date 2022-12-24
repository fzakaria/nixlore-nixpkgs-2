From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Radeon RX 7900 XTX not supported
Date: Sat, 24 Dec 2022 12:13:48 +0000
Message-ID: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Booting into system with Radeon RX 7900 XTX does not show cursor nor has hardware acceleration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Instal Radeon RX 7900 XTX into system
2. Boot into graphical environment

### Expected behavior
A shown hardware cursor and hardware acceleration.

### Screenshots
N/A

### Additional context
Issue for tracking addition of new support.

### Notify maintainers
@K900 @LunNova (gathered from linux-firmware git blame)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05pre436728.652e92b8064`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207552
