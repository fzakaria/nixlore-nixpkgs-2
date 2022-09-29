From: "InLaw" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Update v3.nix
Date: Thu, 29 Sep 2022 09:31:28 +0000
Message-ID: <193488.patch.46113e02791e@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/46113e02791ea39aec2a7cd3518af8cd6a9c278b
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

url doesn't exist anymore
---
 pkgs/applications/networking/insync/v3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index 5efffab51c6c..64b6bf3c7ead 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   meta = with lib; {
+    broken = "url doesn't exist anymore"
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
