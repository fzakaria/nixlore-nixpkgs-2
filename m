From: "Sofi" <sofi+git@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hunspellDicts.nn-no: init at spell-norwegian v2.0.7
Date: Sat, 10 Sep 2022 12:59:19 +0000
Message-ID: <190675.patch.363282dc4cd1@nixpkgs.nixlore.dev>
In-Reply-To: <190675@nixpkgs.nixlore.dev>
References: <190675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190675/commits/363282dc4cd1b18d73c7c8141c051c0c56454126
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 848334dd4943..3eee425d4be8 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -868,4 +868,14 @@ rec {
     shortDescription = "Norwegian Bokmål (Norway)";
     license = with lib.licenses; [ gpl2Only ];
   };
+
+  nn_NO = nn-no;
+  nn-no = mkDictFromLibreOffice {
+    shortName = "nn-no";
+    dictFileName = "nn_NO";
+    sourceRoot = "no";
+    readmeFile = "README_hyph_NO.txt";
+    shortDescription = "Norwegian Nynorsk (Norway)";
+    license = with lib.licenses; [ gpl2Only ];
+  };
 }
