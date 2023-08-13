From: "LyesSaadi" <LyesSaadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mozilla VPN does not remember login after reboots
Date: Sun, 13 Aug 2023 17:52:50 +0000
Message-ID: <248953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248953
X-GitHub-Login: LyesSaadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Everytime I reboot my computer, I need to log again to Mozilla VPN. This didn't use to happen (it started a few weeks ago).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Log in to Mozilla VPN
2. Reboot the computer
3. We need to log in again

### Expected behavior
Remember the log in informations.

### Additional context
This only started to happen a few weeks ago.

### Notify maintainers

@andersk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.2726.18784aac1013`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-hardware, nixos-unstable"`
 - channels(lyes): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248953
