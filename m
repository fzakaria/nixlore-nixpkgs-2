From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] mozc: refactor license comments into multiple lines
Date: Sun, 27 Aug 2023 03:32:34 +0000
Message-ID: <251706.patch.160257ab7c53@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/160257ab7c53f3192ebe3ccddb8bba78c9344439
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 6509ec63a1618..b0d41385e7dc9 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -219,7 +219,11 @@ buildBazelPackage {
     description = "The Open Source edition of Google Japanese Input bundled with the UT dictionary";
     homepage = "https://github.com/google/mozc";
     license = with licenses; [
-      asl20 # abseil-cpp, merge-ut-dictionaries, mozcdic-ut-alt-cannadic, mozcdic-ut-edict2, mozcdic-ut-jawiki, mozcdic-ut-neologd, mozcdic-ut-personal-names, mozcdic-ut-place-names, mozcdic-ut-skk-jisyo, mozcdic-ut-sudachidict
+      asl20 # abseil-cpp, merge-ut-dictionaries, mozcdic-ut-alt-cannadic,
+            # mozcdic-ut-edict2, mozcdic-ut-jawiki, mozcdic-ut-neologd,
+            # mecab-ipadic-neologd, mozcdic-ut-personal-names,
+            # mozcdic-ut-place-names, mozcdic-ut-skk-jisyo,
+            # mozcdic-ut-sudachidict
       bsd2 # japanese-usage-dictionary
       bsd3 # mozc, breakpad, gtest, gyp, japanese-usage-dictionary, protobuf, id.def
       cc-by-sa-30 # jawiki-latest-all-titles, mozcdic-ut-jawiki.txt, jawiki
