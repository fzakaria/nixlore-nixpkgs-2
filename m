From: "mrckndt" <mrckndt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Wed, 22 Sep 2021 15:01:20 +0000
Message-ID: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956
X-GitHub-Login: mrckndt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to start a flatpak which contains `DBusActivatable=true` in its .desktop file it refuses to start (tested in GNOME shell). Commenting out `DBusActivatable=true` (tested in copied .desktop to home dir) or just `flatpak run ....` seems to work fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install e.g. org.gnome.Geary
2. Run it from GNOME shell

### Expected behavior
Flatpak should open.

### Notify maintainers
@jtojnar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.12.13-xanmod1-cacule, NixOS, 21.05.3294.3397f0ede9e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3294.3397f0ede9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138956
