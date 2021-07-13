From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/kde-frameworks/kimageformats.nix
Date: Tue, 13 Jul 2021 17:10:15 +0000
Message-ID: <130115.patch.816bfbffb1e5@nixpkgs.nixlore.dev>
In-Reply-To: <130115@nixpkgs.nixlore.dev>
References: <130115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130115/commits/816bfbffb1e51fd5da4a4a215ac98b763a8a6595
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kimageformats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
index e95e57c3ce96..00a9ef015f29 100644
--- a/pkgs/development/libraries/kde-frameworks/kimageformats.nix
+++ b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
@@ -28,6 +28,6 @@ mkDerivation {
   CXXFLAGS = "-I${getDev ilmbase}/include/OpenEXR";
 
   meta = with lib; {
-    broken = lib.versionOlder qtbase.version "5.14";
+    broken = versionOlder qtbase.version "5.14";
   };
 }
