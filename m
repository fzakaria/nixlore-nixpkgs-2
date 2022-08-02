From: "Oxylibrium" <lucy.satheesan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iina: 1.2.0 -> 1.3.0
Date: Tue, 02 Aug 2022 02:06:59 +0000
Message-ID: <184689.patch.4816cb175c96@nixpkgs.nixlore.dev>
In-Reply-To: <184689@nixpkgs.nixlore.dev>
References: <184689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184689/commits/4816cb175c962b35984c183ccb1f10529e844172
X-GitHub-Login: oxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iina/iina/releases/tag/v1.3.0
---
 pkgs/applications/video/iina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
index 3adb2a926d28..bb3fd9cd5e5b 100644
--- a/pkgs/applications/video/iina/default.nix
+++ b/pkgs/applications/video/iina/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "iina";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${version}/IINA.v${version}.dmg";
-    sha256 = "sha256-kbh+gAVfCXoct6jJGXnetTAzFfIGdVLL5zh/SL/EJzY=";
+    sha256 = "sha256-tQxBaCgAXh7sDcgGbJYe/MOJ5r4aWllVQepi1I0xo5E=";
   };
 
   nativeBuildInputs = [ undmg ];
