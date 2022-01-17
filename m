From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK_THEME is not set by plasma wayland
Date: Mon, 17 Jan 2022 02:10:29 +0000
Message-ID: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `plasmawayland`
2. `nix-shell -I nixpkgs=channel:nixos-unstable -p gtk3.dev --run gtk3-widget-factory`
3. `GTK_THEME=Breeze nix-shell -I nixpkgs=channel:nixos-unstable -p gtk3.dev --run gtk3-widget-factory`
### Expected behavior
Breeze theme is applied to the app

### Screenshots
![image](https://user-images.githubusercontent.com/6931743/149679938-649346c3-e547-4fb0-ae40-d1c5d313253b.png)
![image](https://user-images.githubusercontent.com/6931743/149685650-30e17f0a-d6c0-470c-8d93-53a333669457.png)
### Additional context
GTK applications on Plasma X11 are correctly themed

### Notify maintainers
@NixOS/gnome @NixOS/qt-kde 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/3c249himjn7sh3cwnapmh5qgrnmd42xg-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155292
