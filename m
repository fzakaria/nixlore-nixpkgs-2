From: "William Roe" <git@wjlr.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hikari: 2.0.4 -> 2.1.0
Date: Sun, 26 Jul 2020 14:47:34 +0000
Message-ID: <93921.patch.481eb6e698ec@nixpkgs.nixlore.dev>
In-Reply-To: <93921@nixpkgs.nixlore.dev>
References: <93921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93921/commits/481eb6e698ec60b806031cb000b8906a566e712c
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hikari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hikari/default.nix b/pkgs/applications/window-managers/hikari/default.nix
index 16271864afaa..ed20aaece173 100644
--- a/pkgs/applications/window-managers/hikari/default.nix
+++ b/pkgs/applications/window-managers/hikari/default.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "hikari";
-  version = "2.0.4";
+  version = "2.1.0";
 in
 
 stdenv.mkDerivation {
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://hikari.acmelabs.space/releases/${pname}-${version}.tar.gz";
-    sha256 = "0arm2zmiqf63a7a3nwcqf88lsk79n0ycdqqgz0c2wafvdxl23v3d";
+    sha256 = "14jy0d69nx6q8l2wf4k4hpizalh17mi23qpmw09zrvzhmz65baw4";
   };
 
   nativeBuildInputs = [ pkgconfig bmake ];
