From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update pkgs/development/compilers/gnatboot/default.nix
Date: Mon, 13 Jun 2022 23:00:36 +0000
Message-ID: <177579.patch.db96386da081@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579/commits/db96386da081289ce7ec6bbbc86dd0f620f61fec
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/gnatboot/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
index e8690baa55a7..a319dd660ba7 100644
--- a/pkgs/development/compilers/gnatboot/default.nix
+++ b/pkgs/development/compilers/gnatboot/default.nix
@@ -5,10 +5,9 @@
 stdenv.mkDerivation rec {
   pname = "gnatboot";
   version = "11.2.0-4";
+
   src = fetchzip {
-    url =
-      "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-"
-      + version + "/gnat-x86_64-linux-" + version + ".tar.gz";
+    url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${version}/gnat-x86_64-linux-${version}.tar.gz";
     hash = "sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=";
   };
 
