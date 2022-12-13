From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No title bars in KDE
Date: Tue, 13 Dec 2022 06:07:06 +0000
Message-ID: <205880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205880
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After logging in, windows have no titlebar in Plasma (X11). Setting the theme in the settings restores title bars, but they disappear again after logout/login.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Plasma (X11)

### Expected behavior
Title bars should not disappear.

### Screenshots
![Screenshot_20221213_090134](https://user-images.githubusercontent.com/65870/207238900-463a4b5d-f06e-4d51-957d-941e1f181905.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05pre433819.2dea0f4c2d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(suhr): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205880
