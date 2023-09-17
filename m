From: "honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pretendard: 1.3.5 -> 1.3.6
Date: Sun, 17 Sep 2023 11:38:45 +0000
Message-ID: <255655.patch.aad1263a6774@nixpkgs.nixlore.dev>
In-Reply-To: <255655@nixpkgs.nixlore.dev>
References: <255655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255655/commits/aad1263a67740c4d828aace124758b4623494c05
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index 2f75a5991cb7..1410cc8957f7 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenvNoCC, fetchzip }:
 
 let
-  version = "1.3.5";
+  version = "1.3.6";
 
   mkPretendard = { pname, typeface, hash }:
     stdenvNoCC.mkDerivation {
@@ -35,18 +35,18 @@ in
   pretendard = mkPretendard {
     pname = "pretendard";
     typeface = "Pretendard";
-    hash = "sha256-xCEZlwTPhrNIO6WODl55wo2oin+iMYOL/rVaEybpzr0=";
+    hash = "sha256-L0dF6JEOpREb9P+S8ZF9Sfa2PdtOnLp9SCBD1613PYc=";
   };
 
   pretendard-jp = mkPretendard {
     pname = "pretendard-jp";
     typeface = "PretendardJP";
-    hash = "sha256-x0G7ULzkIJqZlK995+wWKHXZdWryUTRouGTa5LsJQzk=";
+    hash = "sha256-WylqlVx9b0Qt/DNwPpZrhaPrZSABrDGG1b/UdrjrEMI=";
   };
 
   pretendard-std = mkPretendard {
     pname = "pretendard-std";
     typeface = "PretendardStd";
-    hash = "sha256-/I8LZhFB86/+o+IzUP+bSIq7scKPOL7k/6/Bom0ZSqg=";
+    hash = "sha256-Xrh41NlXgFu4zkkfRky0lx630ndjH+BcciH9GQnUOhc=";
   };
 }
