From: =?utf-8?q?Mat=C3=ADas_Lang?= <shareman1204@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.faraday-plugins: fix git repo hash
Date: Sat, 17 Dec 2022 19:37:31 +0000
Message-ID: <206596.patch.5d26ba138ca1@nixpkgs.nixlore.dev>
In-Reply-To: <206596@nixpkgs.nixlore.dev>
References: <206596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206596/commits/5d26ba138ca1cdb69f2123914c131be198b66f04
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git repo hash wasn't updated in the upgrade to 1.8.0, so the package
was being built with the code of version 1.7.0.
---
 pkgs/development/python-modules/faraday-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index bbcd6d600d6c..5553dd2c4ce5 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "infobyte";
     repo = "faraday_plugins";
     rev = "refs/tags/${version}";
-    hash = "sha256-KAfy2AQWZYFT/+rX8dNe8aWTFI0kkGg5IaSHhwYGk3A=";
+    hash = "sha256-P8zR2EhfveuIN/O5cHMuB7tY/5i6a/eKVAnj6Da0j9g=";
   };
 
   propagatedBuildInputs = [
