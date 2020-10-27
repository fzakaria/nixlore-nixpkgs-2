From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latte-dock: build with libsForQt514
Date: Tue, 27 Oct 2020 15:03:00 +0000
Message-ID: <101857.patch.812c6b2cdc58@nixpkgs.nixlore.dev>
In-Reply-To: <101857@nixpkgs.nixlore.dev>
References: <101857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101857/commits/812c6b2cdc58327df8d3cd7c19c574e25053e637
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #101756
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7997136ffb2a..524c111bd6c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25897,7 +25897,7 @@ in
 
   redshift-plasma-applet = libsForQt5.callPackage ../applications/misc/redshift-plasma-applet { };
 
-  latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
+  latte-dock = libsForQt514.callPackage ../applications/misc/latte-dock { };
 
   gnome-themes-extra = gnome3.gnome-themes-extra;
 
