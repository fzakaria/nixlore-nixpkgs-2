From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sweethome3d: 6.6 -> 7.0
Date: Sun, 31 Jul 2022 15:15:19 +0000
Message-ID: <184247.patch.744e7b269e71@nixpkgs.nixlore.dev>
In-Reply-To: <184247@nixpkgs.nixlore.dev>
References: <184247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184247/commits/744e7b269e71356a364b7b75df07c6122e75c2c8
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sweethome3d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
index 3ea247f4b080..ec18bbd33222 100644
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -111,13 +111,13 @@ in {
 
   application = mkSweetHome3D rec {
     pname = lib.toLower module + "-application";
-    version = "6.6";
+    version = "7.0";
     module = "SweetHome3D";
     description = "Design and visualize your future home";
     license = lib.licenses.gpl2Plus;
     src = fetchurl {
       url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      sha256 = "sha256-CnVXpmodmyoZdqmt7OgRyzuLeDhkPhrAS/CldFM8SQs=";
+      sha256 = "sha256-rw0siWBfUwVqGZaF26Ih3BP8/wCL55vzoEY+dCZrhAM=";
     };
     desktopName = "Sweet Home 3D";
     icons = {
