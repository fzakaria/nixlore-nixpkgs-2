From: "ONLYA" <ONLYA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: "vboxsf" during NixOS installation in VirtualBox
Date: Mon, 10 Jul 2023 18:39:34 +0000
Message-ID: <242689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242689
X-GitHub-Login: ONLYA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Configure and install NixOS in VirtualBox with the minimal ISO image with `nixos-install`.

### Build log

https://gist.github.com/ONLYA/45a8a1fe8b2c17ea1e5e0e2372172d21

### Additional context

This is when I am trying to install NixOS on VirtualBox with the Minimal ISO image.
The configuration files for installation are also included in the gist link above.

### Notify maintainers

### Metadata
```console
[root@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.1875.8df7a67abaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05.1875.8df7a67abaf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242689
