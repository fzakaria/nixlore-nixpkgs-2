From: "shalva97" <shalva97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow excluding packages from desktopManager.plasma5
Date: Thu, 20 May 2021 19:35:58 +0000
Message-ID: <123822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123822
X-GitHub-Login: shalva97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
enabling  `services.xserver.desktopManager.plasma5.enable` installs few packages related to KDE desktop. I can not find a way to exclude some of them from this [list](https://github.com/NixOS/nixpkgs/blob/21ff9308b75d448765f7c3704a1459a3d8e1c844/nixos/modules/services/x11/desktop-managers/plasma5.nix#L214)
I dont want Konsole because already have Alacritty, I dont want Spectacle because Flameshot and so on....

Also asked similar question [here](https://discourse.nixos.org/t/how-to-exclude-packages/13039)... 
few days ago I managed to make a workaround by creating another plasma5 and called it [myplasma5](https://github.com/shalva97/nix-config/blob/master/configs/plasma.nix) with few other packages commented out, and it worked. But im afraid it might break in future because there is lot of other logic for installing, which will not be updated automatically.

### Steps to reproduce
services.xserver/desktopManager.plasma5.enable = true;

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123822
