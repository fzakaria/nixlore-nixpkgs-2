From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-tools (missing dependency)
Date: Sun, 12 Mar 2023 05:46:39 +0000
Message-ID: <220782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220782
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package builds without errors, however the **hwmixvolume**  requires python dependency and fails to start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p alsa-tools
2. hwmixvolume
3. /usr/bin/env: ‘python’: No such file or directory

### Expected behavior
hwmixvolume starts

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This is great package, however its partially broken.

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-lqx1, NixOS, 22.11 (Raccoon), 22.11.3042.5eb98948b66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
This is stock 22.11 install with stock lqx (liquorix) linux kernel, nothing unusual. Using pipewire + alsa + plasma.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220782
