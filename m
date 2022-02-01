From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mongomock: 3.23.0 -> 4.0.0
Date: Tue, 01 Feb 2022 02:10:30 +0000
Message-ID: <157632.patch.eca32ec5be66@nixpkgs.nixlore.dev>
In-Reply-To: <157632@nixpkgs.nixlore.dev>
References: <157632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157632/commits/eca32ec5be66ac91af5aea57c8272d2d621a5a83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mongomock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
index 0f2f305c97c3..85e574f0b6d5 100644
--- a/pkgs/development/python-modules/mongomock/default.nix
+++ b/pkgs/development/python-modules/mongomock/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "mongomock";
-  version = "3.23.0";
+  version = "4.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1pdh4pj5n6dsaqy98q40wig5y6imfs1p043cgkaaw8f2hxy5x56r";
+    sha256 = "sha256-sYMsN0jUdETBiGc3PlzqdUwub2RKDPv9Zn8Xj2i97Pw=";
   };
 
   nativeBuildInputs = [
