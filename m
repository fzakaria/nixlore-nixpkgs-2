From: "caionoliver" <caionoliver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: river: Doesn't start 'cause Segmentation fault
Date: Mon, 01 Nov 2021 15:14:40 +0000
Message-ID: <144129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144129
X-GitHub-Login: caionoliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [river](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/window-managers/river/default.nix#L68) doesn't start 'cause probably the wlroots it's causing a compatibility issue. Everytime that i try start river, it doesn't open. I searched on official repository and i found this issue:
https://github.com/riverwm/river/issues/433

The current river's version on nixpkgs repository use **wlroots 0.13.0**, however the available on repository it's **0.14.1**.

Maintainers: @fortuneteller2k @HeavyRain266 @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144129
