From: "InLaw" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update default.nix
Date: Thu, 29 Sep 2022 09:31:30 +0000
Message-ID: <193488.patch.fcbd9531576b@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/fcbd9531576b88b66903c24b5253bd87316bc61c
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index f7e35430477f..c88a49f7774c 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    broken = "url doesn't exist anymore"
+    broken = "url doesn't exist anymore";
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
