From: "Lewis Arias" <lewisgarias@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sm64ex-coop: unstable-2023-02-22 -> unstable-2023-06-25
Date: Fri, 04 Aug 2023 21:33:20 +0000
Message-ID: <247227.patch.e359bfc7aed8@nixpkgs.nixlore.dev>
In-Reply-To: <247227@nixpkgs.nixlore.dev>
References: <247227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247227/commits/e359bfc7aed86478900d0bf33b575fb20c997353
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sm64ex/coop.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/sm64ex/coop.nix b/pkgs/games/sm64ex/coop.nix
index 742f41cea361..2d742a0ab020 100644
--- a/pkgs/games/sm64ex/coop.nix
+++ b/pkgs/games/sm64ex/coop.nix
@@ -7,13 +7,13 @@
 
 callPackage ./generic.nix {
   pname = "sm64ex-coop";
-  version = "unstable-2023-02-22";
+  version = "unstable-2023-06-25";
 
   src = fetchFromGitHub {
     owner = "djoslin0";
     repo = "sm64ex-coop";
-    rev = "8746a503086793c87860daadfaeaaf0a31b2d6cf";
-    sha256 = "sha256-iwJsq0FN9npxveIoMiB7zL5j1V72IExtEpzGj6lwLXQ=";
+    rev = "4f62baebcce44b16a2bd7b0ee903577767e31154";
+    sha256 = "sha256-WlZ8es0JnywUBEWnxlZfcL6GSF4bwqc/rcG8BM15+Lo=";
   };
 
   extraNativeBuildInputs = [
@@ -32,6 +32,7 @@ callPackage ./generic.nix {
       mkdir -p $out/lib
       cp $src/lib/bass/libbass{,_fx}${sharedLib} $out/lib
       cp $src/lib/discordsdk/libdiscord_game_sdk${sharedLib} $out/lib
+      cp -r $src/lang $out/share/sm64ex/lang
     '';
 
   extraMeta = {
