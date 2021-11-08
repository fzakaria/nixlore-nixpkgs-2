From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkml: bump to unreleased version for test suite fix
Date: Mon, 08 Nov 2021 13:39:55 +0000
Message-ID: <145071.patch.89ab524da2fd@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071/commits/89ab524da2fd594c8a6dc4862872f36c91afa5f3
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libkml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libkml/default.nix b/pkgs/development/libraries/libkml/default.nix
index 0e2ab21ee792..8d04356769e8 100644
--- a/pkgs/development/libraries/libkml/default.nix
+++ b/pkgs/development/libraries/libkml/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libkml";
-  version = "1.3.0";
+  version = "unstable-2017-01-15";
 
   src = fetchFromGitHub {
     owner = "libkml";
     repo = pname;
-    rev = version;
-    sha256 = "0gl4cqfps9mzx6hzf3dc10hy5y8smpyf1s31sqm7w343hgsllv0z";
+    rev = "916a801ed3143ab82c07ec108bad271aa441da16";
+    sha256 = "0kgpmmc6dxnpqj90yplg3018d9cyykp6xd2cws49iv91w5k2c11v";
   };
 
   nativeBuildInputs = [
