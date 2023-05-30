From: "Aaron Binford" <aaronbinford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clean up trailing whitespace
Date: Tue, 30 May 2023 14:54:46 +0000
Message-ID: <235013.patch.cfcf29dfad09@nixpkgs.nixlore.dev>
In-Reply-To: <235013@nixpkgs.nixlore.dev>
References: <235013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235013/commits/cfcf29dfad0914ad993da1e3e67bd64002fdd69d
X-GitHub-Login: MisterToolbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/cctv-viewer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/cctv-viewer/default.nix b/pkgs/applications/video/cctv-viewer/default.nix
index ef0140afc170..b9a85c9f8bf9 100644
--- a/pkgs/applications/video/cctv-viewer/default.nix
+++ b/pkgs/applications/video/cctv-viewer/default.nix
@@ -23,11 +23,11 @@ stdenv.mkDerivation rec {
   };
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release" 
+    "-DCMAKE_BUILD_TYPE=Release"
   ];
 
-  nativeBuildInputs = [ 
-    cmake 
+  nativeBuildInputs = [
+    cmake
     makeWrapper
     wrapQtAppsHook
   ];
