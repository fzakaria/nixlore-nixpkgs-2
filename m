From: "Wizard160888" <Wizard160888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm plasma wayland gtk theme
Date: Wed, 19 Apr 2023 16:36:33 +0000
Message-ID: <227091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227091
X-GitHub-Login: Wizard160888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK apps don't appear theme (gtk-decoration-layout, cursor-theme, ...) if 

`services.xserver.displayManager = { lightdm.enable = true; defaultSession = "plasmawayland"; }
services.xserver.desktopManager.plasma5.enable = true;
programs.dconf.enable = true;`

and without DM too.

NixOS, 23.05 (Stoat), 23.05pre474339.f294325aed3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227091
