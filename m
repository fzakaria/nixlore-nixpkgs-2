From: "Tiago Dillenburg" <TiagoDillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/applications/graphics/nsxiv/default.nix
Date: Wed, 13 Oct 2021 13:00:13 +0000
Message-ID: <141497.patch.c455414940cd@nixpkgs.nixlore.dev>
In-Reply-To: <141497@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497/commits/c455414940cd41e42607842f0082def051e15731
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/nsxiv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
index 5b78d828dc1d..f8115dc634c7 100644
--- a/pkgs/applications/graphics/nsxiv/default.nix
+++ b/pkgs/applications/graphics/nsxiv/default.nix
@@ -24,10 +24,10 @@ stdenv.mkDerivation rec {
     install -Dt $out/share/applications nsxiv.desktop
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Neo Simple X Image Viewer";
     homepage = "https://github.com/nsxiv/nsxiv";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
   };
 }
