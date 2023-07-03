From: "plarpoon" <plarpoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hard crash and can't boot after most recent update.
Date: Mon, 03 Jul 2023 18:40:18 +0000
Message-ID: <241329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241329
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Updating NixOS to the latest unstable-channel version of packages won't allow me anymore to boot into my machine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a week old updated version of NixOS (unstable-channel).
2. Without altering anything in configuration.nix just update using: "sudo nix-channel --update && sudo nixos-rebuild switch --upgrade"
3. Crash as in picture.

### Expected behavior
Be able to see GDM.

### Screenshots
[Screenshot of the error](https://i.imgur.com/bYUuQhm.jpeg)

### Additional context
I have currently booted into an older version of the system, thanks for adding this feature.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
environment before the update, as I can't enter into the post-update:
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11pre499022.e18dc963075`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"home-manager, nixos"`
 - channels(plarpoon): `"nixpkgs"`
 - nixpkgs: `/home/plarpoon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241329
