From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gtk settings not respected in plasma wayland session
Date: Fri, 31 Dec 2021 11:24:43 +0000
Message-ID: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The theme of plasma wayland is not applied to gtk applications unlike on the X11 session.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Modify plasma theme
2. Set gtk theme to breeze
3. Start plasmawayland

### Expected behavior
Gtk applications respect the breeze theme

### Screenshots
![immagine](https://user-images.githubusercontent.com/6931743/147820677-6255a64e-0b61-4e2c-9260-0bd3136d6236.png)

### Additional context
This is probably similar to https://github.com/NixOS/nixpkgs/issues/67704

### Notify maintainers

@NixOS/qt-kde @NixOS/gnome

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/3c249himjn7sh3cwnapmh5qgrnmd42xg-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152914
