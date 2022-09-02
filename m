From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] fixup
Date: Fri, 02 Sep 2022 20:01:30 +0000
Message-ID: <189504.patch.9976600eb7ea@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/9976600eb7ea1d0c69c772c4e2fe5e826460763c
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index d2d1648d3986..5b7fecfdd191 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   baseVersion = builtins.concatStringsSep "." (lib.take 2 (builtins.splitVersion version));
   src = fetchurl {
     url = "https://download.qt.io/official_releases/${pname}/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    sha256 = "sha256-4e4e881b2635bac07e785c9e889ab9a253ad47a00074e260cbccdb3c0aef189f";
+    sha256 = "sha256:4e4e881b2635bac07e785c9e889ab9a253ad47a00074e260cbccdb3c0aef189f";
   };
 
   buildInputs = [
