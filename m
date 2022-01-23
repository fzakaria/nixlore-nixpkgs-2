From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: Electron: Ozone/Wayland broken with wlroots 0.15
Date: Sun, 23 Jan 2022 19:43:38 +0000
Message-ID: <156352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156352
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

wlroots 0.15 introduced version 4 of the wl_output protocol, which older electron versions don't support in combination with `--enable-features=UseOzonePlatform --ozone-platform=wayland`. This results in a crash on startup.

Related issues:

- #151902
- #147557 

### Packages affected

- [x] chromium
- [x] google-chrome
- [ ] vscodium
- [ ] vscode
- [ ] discord
- [ ] element-desktop
- [ ] schildi-chat
- [ ] signal-desktop
- [ ] slack
- [ ] plexamp
- [ ] brave

(maintainers: feel free to add any missing ones)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156352
