From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: Update for GNOME 45
Date: Wed, 11 Oct 2023 15:15:07 +0000
Message-ID: <260458.patch.817e2ca434fa@nixpkgs.nixlore.dev>
In-Reply-To: <260458@nixpkgs.nixlore.dev>
References: <260458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260458/commits/817e2ca434fa611d80172ce6ef80dbf332574e18
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   6 +
 pkgs/desktops/gnome/extensions/default.nix    |   3 +-
 .../gnome/extensions/extensionRenames.nix     |  13 +-
 .../desktops/gnome/extensions/extensions.json | 502 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 +
 pkgs/top-level/all-packages.nix               |   1 +
 6 files changed, 279 insertions(+), 247 deletions(-)

[nixlore: this patch is 4314447 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/817e2ca434fa611d80172ce6ef80dbf332574e18.patch
