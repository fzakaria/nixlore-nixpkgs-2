From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gnome3: Package all the Gnome extensions"
Date: Wed, 31 Mar 2021 23:38:14 +0000
Message-ID: <118184.patch.27065924cb05@nixpkgs.nixlore.dev>
In-Reply-To: <118184@nixpkgs.nixlore.dev>
References: <118184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118184/commits/27065924cb05b9797dabec15dd5db179888e7824
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 -
 .../extensions/buildGnomeExtension.nix        |  42 --
 .../gnome-3/extensions/collisions.json        |  58 --
 pkgs/desktops/gnome-3/extensions/default.nix  | 131 -----
 .../gnome-3/extensions/extensions.json        | 512 ------------------
 .../gnome-3/extensions/update-extensions.py   | 254 ---------
 pkgs/top-level/all-packages.nix               |  47 +-
 7 files changed, 43 insertions(+), 1007 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
 delete mode 100644 pkgs/desktops/gnome-3/extensions/collisions.json
 delete mode 100644 pkgs/desktops/gnome-3/extensions/default.nix
 delete mode 100644 pkgs/desktops/gnome-3/extensions/extensions.json
 delete mode 100755 pkgs/desktops/gnome-3/extensions/update-extensions.py

[nixlore: this patch is 310903 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome-3/extensions/collisions.json b/pkgs/desktops/gnome-3/extensions/collisions.json
diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/extensions.json b/pkgs/desktops/gnome-3/extensions/extensions.json
diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/27065924cb05b9797dabec15dd5db179888e7824.patch
