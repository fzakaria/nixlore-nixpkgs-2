From: "AtilaSaraiva" <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mendeley: added atila to maintainers
Date: Tue, 13 Dec 2022 20:59:08 +0000
Message-ID: <205967.patch.31243a31c5b3@nixpkgs.nixlore.dev>
In-Reply-To: <205967@nixpkgs.nixlore.dev>
References: <205967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205967/commits/31243a31c5b3c0cfed3cf1a878f480ced246ba63
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index 01cd0956b728..fc3b7216b7a2 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -38,7 +38,7 @@ in appimageTools.wrapType2 rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers  = with maintainers; [ dtzWill ];
+    maintainers  = with maintainers; [ dtzWill atila ];
   };
 
 }
