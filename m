From: "InLaw" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] insync: 3.3.5.40925 - update meta broken
Date: Thu, 29 Sep 2022 09:31:36 +0000
Message-ID: <193488.patch.121abef949fd@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/121abef949fd321bec2d3653c1082c23405398e9
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken = "url doesn't exist anymore" # provider changed deployment process.
---
 pkgs/applications/networking/insync/v3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index 9b66f1039889..3be4b8144a5b 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
   dontBuild = true;
 
-  meta = with lib; {    
+  meta = with lib; {
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
