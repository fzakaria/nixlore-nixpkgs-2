From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma does not pass color theme to gtk 4 apps
Date: Mon, 17 Jan 2022 02:21:17 +0000
Message-ID: <155293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155293
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even through gtk 4 app recognize the `GTK_THEME=Breeze` setting, they still do not take the color theme set from the system, instead utilizing the default Breeze light color scheme

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `plasmawayland`
2. `nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-demo`
3. ` GTK_THEME=Breeze nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-demo`

### Expected behavior
GTK apps are themed according to the global theme

### Screenshots
![image](https://user-images.githubusercontent.com/6931743/149689392-2fcc7176-c075-459b-9f60-cdb8785905e2.png)
![image](https://user-images.githubusercontent.com/6931743/149689445-cdf57d2f-3fbb-4f73-a55a-101840e92f16.png)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/155293
