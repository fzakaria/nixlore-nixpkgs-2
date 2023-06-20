From: "Tillerino" <tillmann.gaida@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 11:17:13 +0000
Message-ID: <238746.patch.fdbfdee4a458@nixpkgs.nixlore.dev>
In-Reply-To: <238746@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746/commits/fdbfdee4a45878d0727909af0a77d2fbe0a0203f
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/apache-maven/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index cb09482146f1..c6a42aaaef1c 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -4,13 +4,13 @@ assert jdk != null;
 
 stdenv.mkDerivation rec {
   pname = "apache-maven";
-  version = "3.8.6";
+  version = "3.9.2";
 
   builder = ./builder.sh;
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${version}/binaries/${pname}-${version}-bin.tar.gz";
-    sha256 = "sha256-xwR6SN62Jqvyb3GrNkPSltubHmfx+qfZiGN96sh2tak=";
+    sha256 = "sha256-gJ7zIgxtF5GVwGwyTLmm002Oy6Vmxc/Y64MWe8A0EX0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
