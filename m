From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: psst: displays a blank screen on KDE Wayland
Date: Thu, 09 Mar 2023 08:04:35 +0000
Message-ID: <220297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220297
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On KDE using Wayland the window shows a background reflecting the user's color preferences, but doesn't show any content.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE
2. Login to Plasma Wayland
3. Launch Psst

### Expected behavior
PSST should display properly as it does on other OS's.

### Screenshots
![image](https://user-images.githubusercontent.com/12436128/223957921-462366d8-09b7-44d1-9186-2e96be6f577f.png)

### Additional context
This had previously worked for me under Gnome Wayland before I switched to KDE and currently works under Arch with KDE Wayland. It works under XWayland with `GDK_BACKEND=x11` since its GUI uses druid which depends on GTK3.

https://github.com/jpochyla/psst/issues/211

### Notify maintainers
@vbrandl @peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2, NixOS, 23.05 (Stoat), 23.05.20230307.c707238`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(xxx): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220297
