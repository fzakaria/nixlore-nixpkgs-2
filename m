From: "Severyn Lisovskyi" <smlisovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hstr: add darwin support
Date: Sun, 13 Dec 2020 01:00:16 +0000
Message-ID: <106798.patch.58d406b5163f@nixpkgs.nixlore.dev>
In-Reply-To: <106798@nixpkgs.nixlore.dev>
References: <106798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106798/commits/58d406b5163f325781fc0aa4db096fd562740557
X-GitHub-Login: sev3ryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hstr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hstr/default.nix b/pkgs/applications/misc/hstr/default.nix
index 421d02e97b91..c58f87d1ab8f 100644
--- a/pkgs/applications/misc/hstr/default.nix
+++ b/pkgs/applications/misc/hstr/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "Shell history suggest box - easily view, navigate, search and use your command history";
     license = stdenv.lib.licenses.asl20;
     maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
-    platforms = with stdenv.lib.platforms; linux; # Cannot test others
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 
 }
