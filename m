From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 16 Mar 2021 07:23:17 +0000
Message-ID: <116501.patch.8344282cc85a@nixpkgs.nixlore.dev>
In-Reply-To: <116501@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501/commits/8344282cc85aac6096b9b2c90dd2c89de990bbae
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/appimagekit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
index e258ba664c69..620a0b05a95c 100644
--- a/pkgs/tools/package-management/appimagekit/default.nix
+++ b/pkgs/tools/package-management/appimagekit/default.nix
@@ -19,7 +19,7 @@ let
   # squashfuse adapted to nix from cmake experession in "${appimagekit_src}/lib/libappimage/cmake/dependencies.cmake"
   appimagekit_squashfuse = squashfuse.overrideAttrs (attrs: rec {
     pname = "squashfuse";
-    version = "2016-10-09";
+    version = "unstable-2016-10-09";
 
     src = fetchFromGitHub {
       owner = "vasi";
@@ -60,7 +60,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "appimagekit";
-  version = "2020-12-31";
+  version = "unstable-2020-12-31";
 
   src = appimagekit_src;
 
