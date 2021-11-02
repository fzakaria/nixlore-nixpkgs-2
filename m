From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 02 Nov 2021 06:55:49 +0000
Message-ID: <144196.patch.ba40ccec6c9a@nixpkgs.nixlore.dev>
In-Reply-To: <144196@nixpkgs.nixlore.dev>
References: <144196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144196/commits/ba40ccec6c9acd80b39dc4b0b1196ac39d30d7ba
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/kwin-decorations/kde-rounded-corners/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
index 26dbfbf21b7d..06b0e32d1b7a 100644
--- a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
+++ b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
@@ -5,7 +5,7 @@
 , wrapQtAppsHook
 , kwin
 , kdelibs4support
-, epoxy
+, libepoxy
 , libXdmcp
 , lib
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
-  buildInputs = [ kwin kdelibs4support epoxy libXdmcp ];
+  buildInputs = [ kwin kdelibs4support libepoxy libXdmcp ];
 
   meta = with lib; {
     description = "Rounds the corners of your windows";
