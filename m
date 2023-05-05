From: "Norbert Wnuk" <norbert.wnuk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: 3.8.6 -> 3.9.1
Date: Fri, 05 May 2023 18:14:53 +0000
Message-ID: <230162.patch.fea489526a85@nixpkgs.nixlore.dev>
In-Reply-To: <230162@nixpkgs.nixlore.dev>
References: <230162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230162/commits/fea489526a85f10854eb72d788e8f9b6686973b9
X-GitHub-Login: norbertwnuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/apache-maven/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index 8e8df20795b3..34f4066bf194 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -4,13 +4,13 @@ assert jdk != null;
 
 stdenv.mkDerivation rec {
   pname = "apache-maven";
-  version = "3.8.6";
+  version = "3.9.1";
 
   builder = ./builder.sh;
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${version}/binaries/${pname}-${version}-bin.tar.gz";
-    sha256 = "sha256-xwR6SN62Jqvyb3GrNkPSltubHmfx+qfZiGN96sh2tak=";
+    sha256 = "sha256-Z8kHhvfh9hrufT6ke3+YjMjw7pbAyJhLMEiHv9Padaw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
