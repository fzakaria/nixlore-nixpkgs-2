From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken iagno package
Date: Thu, 26 Nov 2020 11:58:35 +0000
Message-ID: <105028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105028
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`error: Package ‘iagno-3.36.4’ in /nix/store/609hmkydz4d12wg491flk2a8wsp3yqm5-nixos-20.09.2016.19db3e5ea27/nixos/pkgs/desktops/gnome-3/games/iagno/default.nix:33 is marked as broken, refusing to evaluate.`

**To Reproduce**
Steps to reproduce the behavior:
1. NixOS 20.09: `nixos-rebuild switch` with services.gnome3.games.enable = true;

**Notify maintainers**
- @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105028
