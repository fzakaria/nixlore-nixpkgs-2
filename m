From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canon-cups-ufr2: remove myself as maintainer
Date: Thu, 20 Jan 2022 17:01:23 +0000
Message-ID: <155910.patch.03affacc8767@nixpkgs.nixlore.dev>
In-Reply-To: <155910@nixpkgs.nixlore.dev>
References: <155910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155910/commits/03affacc87679e2dee187598de246e5e62f479fe
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have a Canon printer so can't reliably maintain this package
---
 pkgs/misc/cups/drivers/canon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
index 8b8fe78a19eb..6a9fc808004e 100644
--- a/pkgs/misc/cups/drivers/canon/default.nix
+++ b/pkgs/misc/cups/drivers/canon/default.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation {
     homepage = "http://www.canon.com/";
     license = licenses.unfree;
     maintainers = with maintainers; [
-      kylesferrazza
+      # please consider maintaining if you are updating this package
     ];
   };
 }
