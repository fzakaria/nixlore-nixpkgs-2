From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 10 Nov 2021 16:45:48 +0000
Message-ID: <145382.patch.0cd1cbefe670@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382/commits/0cd1cbefe67061125fd597e9b76e06f17ae1a3b5
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 pkgs/desktops/gnome/extensions/default.nix    |   1 +
 .../gnome/extensions/extensionRenames.nix     |   4 +-
 .../desktops/gnome/extensions/extensions.json | 285 ++++++++++--------
 4 files changed, 160 insertions(+), 134 deletions(-)

[nixlore: this patch is 1410146 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/0cd1cbefe67061125fd597e9b76e06f17ae1a3b5.patch
