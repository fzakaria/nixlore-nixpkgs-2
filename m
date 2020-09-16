From: "Demyan Rogozhin" <Demyan.Rogozhin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] react-native-debugger: fix build
Date: Wed, 16 Sep 2020 20:49:39 +0000
Message-ID: <98129.patch.e77d4ecac28f@nixpkgs.nixlore.dev>
In-Reply-To: <98129@nixpkgs.nixlore.dev>
References: <98129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98129/commits/e77d4ecac28f14f79eb0df3261e98ad70500eea4
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/react-native-debugger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
index f4cf500c2f9c..ff1b669a2532 100644
--- a/pkgs/development/tools/react-native-debugger/default.nix
+++ b/pkgs/development/tools/react-native-debugger/default.nix
@@ -71,7 +71,7 @@ in stdenv.mkDerivation rec {
     exec = "React\\ Native\\ Debugger";
     desktopName = "React Native Debugger";
     genericName = "React Native Debugger";
-    categories = "Development;Tools;";
+    categories = "Development;Debugger;";
   };
 
   meta = with stdenv.lib; {
