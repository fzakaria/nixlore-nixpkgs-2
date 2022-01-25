From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.groestlcoin_hash: 1.0.1 -> 1.0.3
Date: Tue, 25 Jan 2022 08:39:06 +0000
Message-ID: <156672.patch.42b7c765ba81@nixpkgs.nixlore.dev>
In-Reply-To: <156672@nixpkgs.nixlore.dev>
References: <156672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156672/commits/42b7c765ba81d05332897861369707fbea30691f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groestlcoin_hash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/groestlcoin_hash/default.nix b/pkgs/development/python-modules/groestlcoin_hash/default.nix
index 8bad39da293c..859573d1ca53 100644
--- a/pkgs/development/python-modules/groestlcoin_hash/default.nix
+++ b/pkgs/development/python-modules/groestlcoin_hash/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "groestlcoin_hash";
-  version = "1.0.1";
+  version = "1.0.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=";
+    sha256 = "31a8f6fa4c19db5258c3c73c071b71702102c815ba862b6015d9e4b75ece231e";
   };
 
   pythonImportsCheck = [
