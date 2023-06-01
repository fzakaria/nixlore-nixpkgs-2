From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imageio: 2.28.1 -> 2.30.0
Date: Thu, 01 Jun 2023 20:15:28 +0000
Message-ID: <235451.patch.650448b68e9a@nixpkgs.nixlore.dev>
In-Reply-To: <235451@nixpkgs.nixlore.dev>
References: <235451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235451/commits/650448b68e9a9f55d6069e3d6acab2bff5683c21
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/imageio/imageio/releases/tag/v2.29.0
https://github.com/imageio/imageio/releases/tag/v2.30.0
---
 pkgs/development/python-modules/imageio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index d919c00e74a6..4ed2cf910c01 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "imageio";
-  version = "2.28.1";
+  version = "2.30.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XbUIe+XIFOz34sfTChoVyX7Kl9jCbzHdxU12fUpDvOg=";
+    hash = "sha256-f8atW1Z3yx5YB3h1pyUSqow5K21AiF7KCmqyUO+0uPQ=";
   };
 
   patches = [
