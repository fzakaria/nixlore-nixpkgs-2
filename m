From: "Providence Salumu" <Providence.Salumu@smunix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-cpp: 1.8.2 -> 1.10.0
Date: Fri, 04 Sep 2020 20:53:20 +0000
Message-ID: <97154.patch.976dd4bcaa4b@nixpkgs.nixlore.dev>
In-Reply-To: <97154@nixpkgs.nixlore.dev>
References: <97154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97154/commits/976dd4bcaa4b99a83b94a9419dfff348aa35db23
X-GitHub-Login: smunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ++++++
 pkgs/development/libraries/avro-c++/default.nix | 8 ++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dcf96307c3b7..2a9f36d3fe11 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7090,6 +7090,12 @@
     githubId = 4477729;
     name = "Sergey Mironov";
   };
+  smunix = {
+    email = "Providence.Salumu@smunix.com";
+    github = "smunix";
+    githubId = 540621;
+    name = "Providence Salumu";
+  };
   sna = {
     email = "abouzahra.9@wright.edu";
     github = "s-na";
diff --git a/pkgs/development/libraries/avro-c++/default.nix b/pkgs/development/libraries/avro-c++/default.nix
index 3e7bc67d25b3..a6c0842d0deb 100644
--- a/pkgs/development/libraries/avro-c++/default.nix
+++ b/pkgs/development/libraries/avro-c++/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, cmake, boost, python2}:
+{ stdenv, fetchurl, cmake, boost, python2 }:
 
-let version = "1.8.2"; in
+let version = "1.10.0"; in
 
 stdenv.mkDerivation {
   pname = "avro-c++";
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://apache/avro/avro-${version}/cpp/avro-cpp-${version}.tar.gz";
-    sha256 = "1ars58bfw83s8f1iqbhnqp4n9wc9cxsph0gs2a8k7r9fi09vja2k";
+    sha256 = "1v09x3qy7drsymfrlr8r6izm6cr8jky18hj6p1ddqnapgjh6y0db";
   };
 
   buildInputs = [
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     description = "A C++ library which implements parts of the Avro Specification";
     homepage = "https://avro.apache.org/";
     license = stdenv.lib.licenses.asl20;
-    maintainers = with stdenv.lib.maintainers; [ rasendubi ];
+    maintainers = with stdenv.lib.maintainers; [ rasendubi smunix ];
     platforms = stdenv.lib.platforms.all;
   };
 }
