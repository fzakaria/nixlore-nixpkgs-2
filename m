From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mouse stops working when vmware guest is enabled
Date: Sun, 01 Nov 2020 20:04:19 +0000
Message-ID: <102388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102388
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a NixOS 20.09 guest on a VMWare Windows host, with dwm as my window manager, the mouse cursor neither moves nor registers clicks when `virtualisation.vmware.guest.enable = true`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS 20.09 in VMWare Workstation Player 16 VM (from the minimal ISO)
2. Enable xserver and dwm and `virtualisation.vmware.guest.enable` in `configuration.nix`
3. Run `startx` as normal user with a minimal `~/.xinitrc`

@joamaki, can you have a look?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102388
