From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] arcanPackages.cat9: unstable-2018-09-13 -> unstable-2023-02-11
Date: Tue, 14 Feb 2023 02:44:15 +0000
Message-ID: <216255.patch.d39b1260365d@nixpkgs.nixlore.dev>
In-Reply-To: <216255@nixpkgs.nixlore.dev>
References: <216255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216255/commits/d39b1260365d040a0fef49082eb7cd3e622c3cce
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/cat9/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/arcan/cat9/default.nix b/pkgs/desktops/arcan/cat9/default.nix
index 909f4d57993b..d94f3c59c425 100644
--- a/pkgs/desktops/arcan/cat9/default.nix
+++ b/pkgs/desktops/arcan/cat9/default.nix
@@ -3,15 +3,15 @@
 , fetchFromGitHub
 }:
 
-stdenvNoCC.mkDerivation (finalPackages: {
+stdenvNoCC.mkDerivation (self: {
   pname = "cat9";
-  version = "unstable-2018-09-13";
+  version = "unstable-2023-02-11";
 
   src = fetchFromGitHub {
     owner = "letoram";
-    repo = finalPackages.pname;
-    rev = "754d9d2900d647a0fa264720528117471a32f295";
-    hash = "sha256-UmbynVOJYvHz+deA99lj/BBFOauZzwSNs+qR28pASPY=";
+    repo = "cat9";
+    rev = "1da9949c728e0734a883d258a8a05ca0e3dd5897";
+    hash = "sha256-kit+H9u941oK2Ko8S/1w+3DN6ktnfBtd+3s9XgU+qOQ=";
   };
 
   dontConfigure = true;
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalPackages: {
   meta = with lib; {
     homepage = "https://github.com/letoram/cat9";
     description = "A User shell for LASH";
-    license = licenses.bsd3;
+    license = licenses.unlicense;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.all;
   };
