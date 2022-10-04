From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] yacreader: use lib for maintainer
Date: Tue, 04 Oct 2022 20:41:35 +0000
Message-ID: <194484.patch.a7aa87ae68c4@nixpkgs.nixlore.dev>
In-Reply-To: <194484@nixpkgs.nixlore.dev>
References: <194484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194484/commits/a7aa87ae68c49663b9e0e11ca48b47efb1de721d
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/yacreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
index b95e25033b7c..09e44f58db61 100644
--- a/pkgs/applications/graphics/yacreader/default.nix
+++ b/pkgs/applications/graphics/yacreader/default.nix
@@ -22,6 +22,6 @@ mkDerivation rec {
     description = "A comic reader for cross-platform reading and managing your digital comic collection";
     homepage = "http://www.yacreader.com";
     license = lib.licenses.gpl3;
-    maintainers = with maintainers; [ srapenne ];
+    maintainers = with lib.maintainers; [ srapenne ];
   };
 }
