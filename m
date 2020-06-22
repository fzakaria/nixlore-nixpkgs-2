From: "Kim Burgess" <kim@place.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: 0.12.1 -> 0.13.0
Date: Mon, 22 Jun 2020 02:07:20 +0000
Message-ID: <91262.patch.06e55617a4ba@nixpkgs.nixlore.dev>
In-Reply-To: <91262@nixpkgs.nixlore.dev>
References: <91262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91262/commits/06e55617a4ba3e93123130d55ddef87ff2301813
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ameba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ameba/default.nix b/pkgs/development/tools/ameba/default.nix
index a2d829f85c28..215319e4e65f 100644
--- a/pkgs/development/tools/ameba/default.nix
+++ b/pkgs/development/tools/ameba/default.nix
@@ -2,13 +2,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "ameba";
-  version = "0.12.1";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "crystal-ameba";
     repo = "ameba";
     rev = "v${version}";
-    sha256 = "0c2j2qki0czkpsqxv75qg95pk9f0w4rqa5ln07rs4bj9dk2lrr3l";
+    sha256 = "0h7s40xk7qmrc560k6vyx67lvimp74giwj21a43np0gcxq4f9icd";
   };
 
   meta = with stdenv.lib; {
