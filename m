From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-indicator: 0.9.3 -> 0.9.4
Date: Sun, 15 Oct 2023 00:02:30 +0000
Message-ID: <261039.c1763214053@nixpkgs.nixlore.dev>
In-Reply-To: <261039@nixpkgs.nixlore.dev>
References: <261039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261039#issuecomment-1763214053
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261039` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- geph.gui

  36 packages built:

- alarm-clock-applet
- ayatana-webmail
- ayatana-webmail.dist
- caffeine-ng
- clash-verge
- clipit
- dorion
- gammastep
- gxkb
- gxkb.man
- headset-charge-indicator
- indicator-sound-switcher
- indicator-sound-switcher.dist
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- ledfx
- ledfx.dist
- libayatana-appindicator
- libayatana-appindicator.dev
- libayatana-indicator
- localsend
- modem-manager-gui
- netbird-ui
- pasystray
- plex-mpv-shim
- plex-mpv-shim.dist
- pot
- python310Packages.pystray
- python310Packages.pystray.dist
- python311Packages.pystray
- python311Packages.pystray.dist
- qq
- tailscale-systray
- variety
- variety.dist
- whatsapp-for-linux

The `geph.gui` failure seems unrelated:
```
error: builder for '/nix/store/1c762yc4xdi6pbmwb94fgcxa6swl52az-gephgui-wry-4.7.8-vendor.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > source = "git+https://github.com/tauri-apps/tao?branch=next#97cd0497ae827903f7d67aa1c991a77a397c9cb8"
       > source = "git+https://github.com/tauri-apps/wry?rev=e056fb2a15e29de1b8ed85a548cfeb1f85031357#e056fb2a15e29de1b8ed85a548cfeb1f85031357"
       >
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
       >
       For full logs, run 'nix log /nix/store/1c762yc4xdi6pbmwb94fgcxa6swl52az-gephgui-wry-4.7.8-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/r4n1mjfmi4spn7qymnh1a1w02jmm6a1q-gephgui-wry-4.7.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5kdpq6z36lcrnhxgchzna8w9fddm1bar-geph-gui-4.7.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ikb89f7w0g383p3awzrf60a0yfag2rn0-review-shell.drv' failed to build
```
