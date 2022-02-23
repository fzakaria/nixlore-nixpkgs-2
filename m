From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmobar causes segmentation fault on startup
Date: Wed, 23 Feb 2022 17:40:21 +0000
Message-ID: <161556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161556
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching xmobar in normal use, it immediately exits with a segmentation fault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a valid xmobarrc
2. Run "xmobar xmobarrc"
3. zsh: segmentation fault (core dumped)  xmobar xmobarrc

### Expected behavior
xmobar should start and run without a segmentation fault.

### Screenshots
n/a

### Additional context
xmobar --version does run and reports "0.41"

xmobar is installed with home-manager

Tried both 21.11 and unstable channels, both have the same issue:
* home-manager https://github.com/nix-community/home-manager/archive/release-21.11.tar.gz
* nixos-unstable https://nixos.org/channels/nixos-unstable

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[:~] >130< % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.74, NixOS, 21.05.3896.b0274abf850 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05pre352042.60c52a73f1d"`
 - channels(phunt): `"home-manager-21.11, nixos-unstable-22.05pre356435.7f9b6e2babf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161556
