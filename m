From: "akr2002" <akr2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Downloading an OS in GNOME Boxes crashes display manager (?)
Date: Sat, 22 Jul 2023 17:32:15 +0000
Message-ID: <244863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244863
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Same as title. But unsure if it is the DE or the display manager. I couldn't find anything helpful in journalctl.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get GNOME Boxes
```nix
nix shell nixpkgs#gnome.gnome-boxes
```
2. Run `gnome-boxes`
3. Click on the '+' button, select an OS (Ubuntu 22.04 in my case)
4. Instant crash.

Version: 44.2
Tried running both on X11 and Wayland. Same result.

### Expected behavior
The OS downloads and the virtual machine should be in install phase.

### Notify maintainers
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230721.9ca7856`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(user): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I am unsure if this issue is specific to GNOME or unique to NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244863
