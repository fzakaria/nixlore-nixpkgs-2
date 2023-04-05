From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] flann: add maintainer tmarkus
Date: Wed, 05 Apr 2023 12:45:39 +0000
Message-ID: <224817.patch.bc4029adb885@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/bc4029adb885ba319d4a1656abf1bbb6b585c234
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index b17f5925ae7f..927bd483654a 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/flann-lib/flann";
     license = lib.licenses.bsd3;
     description = "Fast approximate nearest neighbor searches in high dimensional spaces";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tmarkus ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
