From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: Update for GNOME 44
Date: Sun, 09 Apr 2023 07:00:43 +0000
Message-ID: <225381.patch.c9e56bdab705@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381/commits/c9e56bdab7058e5b6342a7303889cd321b1dc4a2
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  39 +-
 pkgs/desktops/gnome/extensions/default.nix    |   3 +-
 .../gnome/extensions/extensionRenames.nix     |  18 +-
 .../desktops/gnome/extensions/extensions.json | 488 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 +
 pkgs/top-level/all-packages.nix               |   1 +
 6 files changed, 303 insertions(+), 247 deletions(-)

[nixlore: this patch is 3849165 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c9e56bdab7058e5b6342a7303889cd321b1dc4a2.patch
