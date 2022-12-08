From: "William" <31864305+baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] with lib.maintainers
Date: Thu, 08 Dec 2022 15:14:46 +0000
Message-ID: <205144.patch.3d5e0b18704d@nixpkgs.nixlore.dev>
In-Reply-To: <205144@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144/commits/3d5e0b18704d3d862182719bdc40abe7875a4645
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 5e040539f80e..592a07f39082 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -888,7 +888,7 @@ rec {
     readmeFile = "README_pt_PT.txt";
     shortDescription = "Portuguese (Portugal)";
     license = with lib.licenses; [ gpl2 lgpl21 mpl11 ];
-    maintainers = with maintainers; [ baduhai ];
+    maintainers = with lib.maintainers; [ baduhai ];
   };
 
   pt_BR = pt-br;
@@ -898,6 +898,6 @@ rec {
     readmeFile = "README_pt_BR.txt";
     shortDescription = "Brazilian Portuguese (Brazil)";
     license = with lib.licenses; [ lgpl3 ];
-    maintainers = with maintainers; [ baduhai ];
+    maintainers = with lib.maintainers; [ baduhai ];
   };
 }
