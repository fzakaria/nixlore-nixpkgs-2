From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail: 4.2 -> 4.2.2
Date: Sun, 23 Apr 2023 15:07:04 +0000
Message-ID: <227822.patch.c1c98d9cc805@nixpkgs.nixlore.dev>
In-Reply-To: <227822@nixpkgs.nixlore.dev>
References: <227822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227822/commits/c1c98d9cc805ab2992b13a1c0b4b15fad400a976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wagtail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 5d14f80369e7..afdd14ec9d74 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -23,11 +23,11 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "4.2";
+  version = "4.2.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-VUdVG2YHfH1Q3QGx8Gvg2DuJolxlq6REZmn8fG8xgxw=";
+    sha256 = "sha256-s89gs3H//Dc3k6BLZUC4APyDgiWY9LetWAkI+kXQTf8=";
   };
 
   propagatedBuildInputs = [
