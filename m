From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] qtcreator: 8.0.1 -> 9.0.1
Date: Fri, 02 Sep 2022 20:01:29 +0000
Message-ID: <189504.patch.41e85503b37a@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/41e85503b37a2bdea2d3b157473cf65f448085bf
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index d91a452cf4e0..d2d1648d3986 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -36,11 +36,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "qtcreator";
-  version = "8.0.1";
+  version = "9.0.1";
   baseVersion = builtins.concatStringsSep "." (lib.take 2 (builtins.splitVersion version));
   src = fetchurl {
     url = "https://download.qt.io/official_releases/${pname}/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    sha256 = "sha256-4s4gCnnHTc1jZ9y7g8g5wcILLMB31qZYY56s3opKuGU=";
+    sha256 = "sha256-4e4e881b2635bac07e785c9e889ab9a253ad47a00074e260cbccdb3c0aef189f";
   };
 
   buildInputs = [
