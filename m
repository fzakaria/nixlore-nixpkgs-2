From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: 3.8.2 -> 3.8.3
Date: Tue, 26 Oct 2021 02:12:54 +0000
Message-ID: <142913.patch.ab3b7624605a@nixpkgs.nixlore.dev>
In-Reply-To: <142913@nixpkgs.nixlore.dev>
References: <142913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142913/commits/ab3b7624605a9da5c974626df5bcac5609707930
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/apache-maven/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index 64234b824c9d..e76d424953b8 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -4,13 +4,13 @@ assert jdk != null;
 
 stdenv.mkDerivation rec {
   pname = "apache-maven";
-  version = "3.8.2";
+  version = "3.8.3";
 
   builder = ./builder.sh;
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${version}/binaries/${pname}-${version}-bin.tar.gz";
-    sha256 = "sha256-ja4QsJ/re45MB5/DmhHzKWq2MP2bxE7OoPsojOx3cPc=";
+    sha256 = "sha256-DxWX0RCFuP6T2EZSoYxt7qcezp+rukWgLPZgDHdY/Vs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
