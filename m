From: "Krzysztof Kotlenga" <k.kotlenga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mfcl8690cdwlpr: Make it installable on x86_64-linux
Date: Tue, 24 Jan 2023 21:04:41 +0000
Message-ID: <212486.patch.bf4959f1a574@nixpkgs.nixlore.dev>
In-Reply-To: <212486@nixpkgs.nixlore.dev>
References: <212486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212486/commits/bf4959f1a574dbeac46675da0eb351ed8f777f7f
X-GitHub-Login: pocek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a strange omission, because it works without a hitch.
Tested using cups and mfcl8690cdwcupswrapper, which uses this package.
---
 pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix b/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
index 8a0b981a8235..f290b9563cc7 100644
--- a/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = [ ];
-    platforms = [ "i686-linux" ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
   };
 }
