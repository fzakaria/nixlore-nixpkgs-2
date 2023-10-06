From: "clr-cera" <clrcera05@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix dir mistake
Date: Fri, 06 Oct 2023 02:47:20 +0000
Message-ID: <259293.patch.a8ee2804ee6a@nixpkgs.nixlore.dev>
In-Reply-To: <259293@nixpkgs.nixlore.dev>
References: <259293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259293/commits/a8ee2804ee6a8794338c33c8b6264f7fd0cab897
X-GitHub-Login: clr-cera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/candy-icons/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
index e37d7326925e..ade415dd867a 100644
--- a/pkgs/data/icons/candy-icons/default.nix
+++ b/pkgs/data/icons/candy-icons/default.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitHub,
 }:
-
 stdenv.mkDerivation {
   pname = "candy-icons";
   version = "2023-10-03";
@@ -14,10 +13,10 @@ stdenv.mkDerivation {
     rev = "bcf24f3308cc5e39f3e7d1bb43cb26f627f9ba8f";
     sha256 = "sha256-NCXxH04GvrPE5mQO7JrU6SkjA+BaZokhyjKsm8m9p3g=";
   };
-
+  
   installPhase = ''
-    mkdir -p $out/share/icons
-    cp -r . $out/share/icons
+    mkdir -p $out/share/icons/candy-icons
+    cp -r . $out/share/icons/candy-icons
   '';
 
   meta = with lib; {
