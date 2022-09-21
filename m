From: "Serhii Zhuravel" <1804871+dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 7.49.0
Date: Wed, 21 Sep 2022 15:56:15 +0000
Message-ID: <192269.patch.a7f46335f73f@nixpkgs.nixlore.dev>
In-Reply-To: <192269@nixpkgs.nixlore.dev>
References: <192269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192269/commits/a7f46335f73fbb33fb3d0c9a1703eb762399b25c
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/termius/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
index 23fff7a7c43a..31b23d4a17c1 100644
--- a/pkgs/applications/networking/termius/default.nix
+++ b/pkgs/applications/networking/termius/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "termius";
-  version = "7.47.3";
+  version = "7.49.0";
 
   src = fetchurl {
     # find the latest version with
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_url' -r
     # and the sha512 with
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_sha512' -r
-    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_129.snap";
-    sha512 = "dc1ce0d3eec7bb60deb1df258f77cd42bcb3be90499115bbc93867f857019bca7bf7ffa1b35711e5524ebdf75406c7bc93bc616fcf48bbd26b102fd6df8ae76f";
+    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_131.snap";
+    sha512 = "67e0b00e96dbbf2f84732ea53f9e4fef0049a42db8f07b455b7f37bd4186bd28faa1a61f3f52012315cc402012e563b61d453e9effe1b021db54e6b480a3cd0a";
   };
 
   desktopItem = makeDesktopItem {
