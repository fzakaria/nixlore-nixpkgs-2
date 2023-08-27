From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] mozc: document licenses
Date: Sun, 27 Aug 2023 03:32:29 +0000
Message-ID: <251706.patch.05bb0e36564f@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/05bb0e36564fb1ab7fbed30e2efa100698d6faf2
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 69d6a3853586b..57c1160f28e3b 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -217,16 +217,15 @@ buildBazelPackage {
     description = "The Open Source edition of Google Japanese Input bundled with the UT dictionary";
     homepage = "https://github.com/google/mozc";
     license = with licenses; [
-      asl20
-      bsd2
-      bsd3
-      cc-by-sa-30
-      cc-by-sa-40
-      gpl2Only
-      ipa
-      mit
-      mspl
-      publicDomain
+      asl20 # abseil-cpp, merge-ut-dictionaries, mozcdic-ut-alt-cannadic, mozcdic-ut-edict2, mozcdic-ut-jawiki, mozcdic-ut-neologd, mozcdic-ut-personal-names, mozcdic-ut-place-names, mozcdic-ut-skk-jisyo, mozcdic-ut-sudachidict
+      bsd2 # japanese-usage-dictionary
+      bsd3 # mozc, breakpad, gtest, gyp, japanese-usage-dictionary, protobuf, id.def
+      cc-by-sa-30 # jawiki-latest-all-titles, mozcdic-ut-jawiki.txt, jawiki
+      cc-by-sa-40 # mozcdic-ut-edict2.txt
+      gpl2Only # mozcdic-ut-alt-cannadic.txt
+      gpl2Plus # mozcdic-ut-skk-jisyo.txt
+      mit # wil
+      publicDomain # src/data/test/stress_test, mozcdic-ut-place-names.txt, jp-zip-codes
     ];
     maintainers = with maintainers; [ musjj ];
     platforms = platforms.linux;
