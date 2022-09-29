From: "InLaw" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update v3.nix
Date: Thu, 29 Sep 2022 09:31:33 +0000
Message-ID: <193488.patch.b6a7a3f8c95f@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/b6a7a3f8c95f8c8d45604f88d0f915a7703331cf
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/v3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index 876cbee9e705..f312fa6d29a2 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   meta = with lib; {
-    broken = "url doesn't exist anymore";
+    broken = true;
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
