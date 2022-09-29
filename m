From: "InLaw" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Update default.nix
Date: Thu, 29 Sep 2022 09:31:29 +0000
Message-ID: <193488.patch.b6a43bb53162@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/b6a43bb531629867d121aa43f8125a84d2031578
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

url doesn't exist anymore
---
 pkgs/applications/networking/insync/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index 5992453975d9..f7e35430477f 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    broken = "url doesn't exist anymore"
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
