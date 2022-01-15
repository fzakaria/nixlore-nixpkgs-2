From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start VLC on Wayland
Date: Sat, 15 Jan 2022 10:25:48 +0000
Message-ID: <155092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155092
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Packaged VLC does not seem to support wayland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vlc
2. Start with `QT_QPA_PLATFORM=wayland vlc` on e.g. sway
3. VLC opens as a XWayland window

### Expected behavior
VLC opens as a Wayland native window

### Screenshots
Not applicable

### Additional context
Possibly related to VLC not depending on qtwayland.

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

EDIT: Typo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155092
