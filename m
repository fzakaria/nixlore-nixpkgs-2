From: "honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pretendard: 1.3.4 -> 1.3.5
Date: Sun, 17 Sep 2023 11:38:44 +0000
Message-ID: <255655.patch.1fe241afef60@nixpkgs.nixlore.dev>
In-Reply-To: <255655@nixpkgs.nixlore.dev>
References: <255655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255655/commits/1fe241afef603625deece85c230365b693fa2297
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index 5e016ab3e9cf..2f75a5991cb7 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenvNoCC, fetchzip }:
 
 let
-  version = "1.3.4";
+  version = "1.3.5";
 
   mkPretendard = { pname, typeface, hash }:
     stdenvNoCC.mkDerivation {
@@ -35,18 +35,18 @@ in
   pretendard = mkPretendard {
     pname = "pretendard";
     typeface = "Pretendard";
-    hash = "sha256-rkjT0zuNDBu/TF21o8DH1K9AqimTRvYkntmqwqVdgXQ=";
+    hash = "sha256-xCEZlwTPhrNIO6WODl55wo2oin+iMYOL/rVaEybpzr0=";
   };
 
   pretendard-jp = mkPretendard {
     pname = "pretendard-jp";
     typeface = "PretendardJP";
-    hash = "sha256-u9XT6Xyn6B+TNRd7Pg8z4QEh6gkG1t4084sxkZioaIc=";
+    hash = "sha256-x0G7ULzkIJqZlK995+wWKHXZdWryUTRouGTa5LsJQzk=";
   };
 
   pretendard-std = mkPretendard {
     pname = "pretendard-std";
     typeface = "PretendardStd";
-    hash = "sha256-JgaCRXMntf/EJDS8Mm+xJemW4fcrOXnAPgEtvi7/Qok=";
+    hash = "sha256-/I8LZhFB86/+o+IzUP+bSIq7scKPOL7k/6/Bom0ZSqg=";
   };
 }
