From: "honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pretendard: 1.3.7 -> 1.3.8
Date: Sun, 17 Sep 2023 11:38:47 +0000
Message-ID: <255655.patch.85848f01ec99@nixpkgs.nixlore.dev>
In-Reply-To: <255655@nixpkgs.nixlore.dev>
References: <255655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255655/commits/85848f01ec996ac02575a3d4c3be0a24146e5b6a
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index 7d902660e291..8c4cbd103735 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenvNoCC, fetchzip }:
 
 let
-  version = "1.3.7";
+  version = "1.3.8";
 
   mkPretendard = { pname, typeface, hash }:
     stdenvNoCC.mkDerivation {
@@ -35,24 +35,24 @@ in
   pretendard = mkPretendard {
     pname = "pretendard";
     typeface = "Pretendard";
-    hash = "sha256-p5yu0EcLp8dnj9aeQqAVL7jLD0eu/Er47D8NP8GqulY=";
+    hash = "sha256-Re4Td9uA8Qn/xv39Bo9i3gShYWQ1mRX44Vyx7/i4xwI=";
   };
 
   pretendard-gov = mkPretendard {
     pname = "pretendard-gov";
     typeface = "PretendardGOV";
-    hash = "sha256-gXI1S+zOKaM25OgMS0yYOrXuTxzLiIxp0dnB5lhtzyA=";
+    hash = "sha256-GQv/Ia91QgXZwFX+WdE7aRFUJFWhCMLFY86gu4Ii2w8=";
   };
 
   pretendard-jp = mkPretendard {
     pname = "pretendard-jp";
     typeface = "PretendardJP";
-    hash = "sha256-QM0Dd+Jh+K+uJB3nJXCkwoR8p/aNW5CpjlM81VR61Lc=";
+    hash = "sha256-7OLInF1XUQxyHyb9a0zyfCLZrdcxMTM2QeBe3lwLJ0A=";
   };
 
   pretendard-std = mkPretendard {
     pname = "pretendard-std";
     typeface = "PretendardStd";
-    hash = "sha256-UH4xgjf0blDX1djg0SC5sgpz3gTq1MsPoYOkYjJi+tI=";
+    hash = "sha256-DCR6KUAblVjhapqMn2p0nzndEJm4OCawGV3nAWZvSBs=";
   };
 }
