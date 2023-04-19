From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/compilers/flix/default.nix
Date: Wed, 19 Apr 2023 09:52:46 +0000
Message-ID: <227034.patch.96ef49014708@nixpkgs.nixlore.dev>
In-Reply-To: <227034@nixpkgs.nixlore.dev>
References: <227034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227034/commits/96ef490147083133d64118f5cb4967cd93546789
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/flix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flix/default.nix b/pkgs/development/compilers/flix/default.nix
index 6e95e86e420a..2b4c8dc50f2b 100644
--- a/pkgs/development/compilers/flix/default.nix
+++ b/pkgs/development/compilers/flix/default.nix
@@ -30,6 +30,6 @@ stdenvNoCC.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
     maintainers = with maintainers; [ athas ];
-    platforms = platforms.all;
+    inherit (jre.meta) platforms;
   };
 }
