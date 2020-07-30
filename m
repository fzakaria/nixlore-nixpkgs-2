From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot change to ad2p bluetooth profile with pipewire
Date: Thu, 30 Jul 2020 10:50:03 +0000
Message-ID: <94223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94223
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When `config.xdg.portals.extraPortals` is set to something and `services.pipewire.enable` is true, I cannot set my bluetooth profile to ad2p, which effectively makes the sound on my computer unusable (which is unideal as setting these options was an attempt to get screen sharing working in video calls)

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.pipewire.enable = true`
2. Set `config.xdg.portals.enable = true; config.xdg.portals.extraPortals = [ pkgs.xdg-desktop-portal-wlr ]` (also fails with xdg-desktop-portal-kde)
3. Try to set bluetooth profile with `pactl` or pavucontrol.

**Expected behavior**
Bluetooth profile should switch


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.09pre236091.28fce082c8c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236091.28fce082c8c, all-hies, emacs, home-manager, nixpkgs-wayland"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94223
