From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] fcitx5-mozc: unstable-2023-08-18 -> unstable-2024-02-09
Date: Sun, 27 Aug 2023 03:32:30 +0000
Message-ID: <251706.patch.a27499045f1f@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/a27499045f1fc4e12f27542a67dd9ecadbb6c1d2
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
index e7b278a02e215..258fd43d62148 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
@@ -13,14 +13,14 @@
 
 buildBazelPackage {
   pname = "fcitx5-mozc";
-  version = "unstable-2023-08-18";
+  version = "unstable-2024-02-09";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "mozc";
     fetchSubmodules = true;
-    rev = "198608e08393dd26a81cd091e4916dfbc4196e5e";
-    hash = "sha256-6hTFCohmz+ijwWLQu65kKpiihs7XKqph3/JDwQjSHBw=";
+    rev = "c687b82fccd443917359a5c2a7b9b1c5fd3737c9";
+    hash = "sha256-lXEW7F7ctI7kNdKEjdeYHbyeF8hf6C5AohoWVIfDbjM=";
   };
 
   sourceRoot = "source/src";
@@ -62,7 +62,7 @@ buildBazelPackage {
       rm -rf $bazelOut/external/fcitx5
     '';
 
-    sha256 = "sha256-Ix9l9XPySNShThxubBVqHAHSNA/Lp6bJiMP1kVBqNZo=";
+    sha256 = "sha256-nJbxmF5zbPO7HrFDeI5Ur42ID0M4pqGZoxEF+CBRQ/E=";
   };
 
   buildAttrs = {
