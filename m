From: "Serhii Zhuravel" <1804871+dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termius: 7.45.3 -> 7.47.3
Date: Wed, 21 Sep 2022 15:56:14 +0000
Message-ID: <192269.patch.92c770f3ec3e@nixpkgs.nixlore.dev>
In-Reply-To: <192269@nixpkgs.nixlore.dev>
References: <192269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192269/commits/92c770f3ec3e12df138851c219b5b9856d0e1bc1
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/termius/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
index e349cf0db141..23fff7a7c43a 100644
--- a/pkgs/applications/networking/termius/default.nix
+++ b/pkgs/applications/networking/termius/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "termius";
-  version = "7.45.3";
+  version = "7.47.3";
 
   src = fetchurl {
     # find the latest version with
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_url' -r
     # and the sha512 with
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_sha512' -r
-    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_123.snap";
-    sha512 = "1a43ece6ccb0f5a7b29a3ff0c41f27b0d82bd90214cc3d0b88dbd57ecaf2f59c092906e7ed377e3d04f2fc418027f7a0cb7f2e4458ef619663b84b080581c375";
+    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_129.snap";
+    sha512 = "dc1ce0d3eec7bb60deb1df258f77cd42bcb3be90499115bbc93867f857019bca7bf7ffa1b35711e5524ebdf75406c7bc93bc616fcf48bbd26b102fd6df8ae76f";
   };
 
   desktopItem = makeDesktopItem {
