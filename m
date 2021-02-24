From: "Travis Whitton" <tinymountain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/top-level/all-packages.nix
Date: Wed, 24 Feb 2021 00:17:09 +0000
Message-ID: <114190.patch.68a0db82b7c3@nixpkgs.nixlore.dev>
In-Reply-To: <114190@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190/commits/68a0db82b7c33ed67ce1332aad52669178a08b4a
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 928851771f96..c9c581d81bff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -151,8 +151,7 @@ in
   alda = callPackage ../development/interpreters/alda { };
 
   ags = callPackage ../games/ags {
-    inherit (xorg) libXext libXxf86vm ;
-    inherit (pkgs.xorg) libX11 ;
+    inherit (xorg) libX11 libXext libXxf86vm ;
   };
 
   among-sus = callPackage ../games/among-sus { };
