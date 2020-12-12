From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Sat, 12 Dec 2020 13:26:30 +0000
Message-ID: <106638.c743756051@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-743756051
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am on Wayland, as Xorg doesn't work on my laptop properly. What would be the quickest way to launch, say, a window with Openbox inside to test an Xorg-only app?

```
$ env | grep -ie wayland -e qt
QTWEBKIT_PLUGIN_PATH=/home/vika/.local/share/flatpak/exports/lib/mozilla/plugins/:/var/lib/flatpak/exports/lib/mozilla/plugins/:/home/vika/.nix-profile/lib/mozilla/plugins/:/etc/profiles/per-user/vika/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
WAYLAND_DISPLAY=wayland-0
QT_QPA_PLATFORMTHEME=gtk2
BEMENU_BACKEND=wayland
SDL_VIDEODRIVER=wayland
XDG_SESSION_TYPE=wayland
QT_PLUGIN_PATH=/home/vika/.local/share/flatpak/exports/lib/qt4/plugins:/home/vika/.local/share/flatpak/exports/lib/kde4/plugins:/var/lib/flatpak/exports/lib/qt4/plugins:/var/lib/flatpak/exports/lib/kde4/plugins:/home/vika/.nix-profile/lib/qt4/plugins:/home/vika/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/vika/lib/qt4/plugins:/etc/profiles/per-user/vika/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
QT_WAYLAND_DISABLE_WINDOWDECORATION=1
QT_QPA_PLATFORM=wayland
MOZ_ENABLE_WAYLAND=1
```
