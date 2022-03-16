From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma: enable power-profiles-daemon by default
Date: Wed, 16 Mar 2022 15:38:00 +0000
Message-ID: <164451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164451
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE Plasma supports the power profiles feature [since 5.23](https://pointieststick.com/2021/07/23/this-week-in-kde-power-profiles-and-a-more-polished-kickoff/), but [unlike Gnome](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome.nix#L360), enabling `services.xserver.desktopManager.plasma5.enable` doesn't activate the feature by default.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.desktopManager.plasma5.enable = true;`
2. Open Plasma;
3. Click on the battery icon;
4. There are no power profiles.

### Expected behavior
You should see the power profiles.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164451
