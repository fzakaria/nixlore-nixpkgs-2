From: "ijaketak" <ijaketak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyuv-1.4.0 not supported for interpreter python3.10
Date: Sat, 02 Jul 2022 03:20:57 +0000
Message-ID: <179857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179857
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `powerline`

### Build log
```
error: pyuv-1.4.0 not supported for interpreter python3.10
(use '--show-trace' to show detailed location information)
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.197, NixOS, 22.11 (Raccoon), 22.11pre385637.3d7435c638b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, musnix, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179857
