From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/chemistry/apbs/default.nix
Date: Mon, 08 May 2023 09:54:00 +0000
Message-ID: <230644.patch.2a2580120225@nixpkgs.nixlore.dev>
In-Reply-To: <230644@nixpkgs.nixlore.dev>
References: <230644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230644/commits/2a2580120225cf718f5707937cee5e52bf058b63
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/apbs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/apbs/default.nix b/pkgs/applications/science/chemistry/apbs/default.nix
index 700292f354eb..2a892dd56253 100644
--- a/pkgs/applications/science/chemistry/apbs/default.nix
+++ b/pkgs/applications/science/chemistry/apbs/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # ImportFETK.cmake downloads source and builds fetk
     substituteInPlace CMakeLists.txt \
-      --replace "include(ImportFETK)" ""
+      --replace "include(ImportFETK)" "" \
       --replace 'import_fetk(''${FETK_VERSION})' ""
   '';
 
