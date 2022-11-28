From: "Valentin" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 9.31.0 -> 10.5.2
Date: Mon, 28 Nov 2022 16:24:18 +0000
Message-ID: <203471.patch.bc92d29b595b@nixpkgs.nixlore.dev>
In-Reply-To: <203471@nixpkgs.nixlore.dev>
References: <203471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203471/commits/bc92d29b595b1d879e3bbc657bddd9d19f6cc3aa
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 7427ee50e3ba..88f67e57e6b7 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -2,14 +2,14 @@
 
 let
   pname = "postman";
-  version = "9.31.0";
+  version = "10.5.2";
   meta = with lib; {
     homepage = "https://www.getpostman.com";
     description = "API Development Environment";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.postman;
     platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
-    maintainers = with maintainers; [ johnrichardrinehart evanjs tricktron Crafter ];
+    maintainers = with maintainers; [ johnrichardrinehart evanjs tricktron Crafter Vinetos ];
   };
 
 in
