From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/dolphin: update extraPackages.description
Date: Sun, 17 Sep 2023 13:08:25 +0000
Message-ID: <255675.patch.94c83a1362bf@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/94c83a1362bf5b8f58216fff107fd728edccc66d
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as suggested by @lf-
---
 nixos/modules/programs/dolphin.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index af476d7693b2..fbc1e52dd0d4 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -31,11 +31,12 @@ in
           kdegraphics-thumbnailers
         ];
       '';
-      description = lib.mdDoc ''
+      description = mdDoc ''
         Extra packages that enhance Dolphin's functionality.
 
-        These packages are not strictly needed to resolve any UI inconsistency,
-        but are nice to have in most cases.
+        These packages are not strictly required to have dolphin basically work,
+        but add useful features such as thumbnails, network/device filesystem
+        access, and similar.
       '';
       example = literalExpression ''
         with pkgs.libsForQt5; [
