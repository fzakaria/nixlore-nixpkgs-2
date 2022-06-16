From: "k-u-bux" <k-u-bux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guest troubles in Virtualbox after updating host to 22.05
Date: Thu, 16 Jun 2022 18:18:28 +0000
Message-ID: <177911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177911
X-GitHub-Login: k-u-bux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating the host system to NixOS 22.05, any linux guest under virtualbox running gnome-shell or kde has trouble. The gnome-shell randomly restarts (usually once a minute); and under kde the title bars of windows are missing. This happens in any virtual machine. If the guest is running mate, there does not appear to be a problem.



### Steps To Reproduce
Steps to reproduce the behavior:
1. start a linux guest in virtualbox
2. login in the guest with the gnome-desktop
3. open a window and move it around.
The window will get stuck after a few moments and gnome-shell restarts killing the window.

### Expected behavior
The window should move and gnome-shell should not flinch.

### Metadata
Output of `nix-shell -p nix-info --run "nix-info -m"` follows:
- system: `"x86_64-linux"`
 - host os: `Linux 5.17.14, NixOS, 22.05 (Quokka), 22.05.926.8b538fcb329`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(bux): `"home-manager, nixos-22.05, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11, nixos-22.05-22.05, nixos-unstable, nixpkgs-unstable"`
 - channels(root): `"nixos-22.05, nixos-21.05-21.05, nixos-21.11-21.11, nixos-22.05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177911
