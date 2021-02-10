From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.unidecode: 1.1.1 -> 1.2.0
Date: Wed, 10 Feb 2021 09:51:39 +0000
Message-ID: <112638.patch.42ef1658d931@nixpkgs.nixlore.dev>
In-Reply-To: <112638@nixpkgs.nixlore.dev>
References: <112638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112638/commits/42ef1658d9316c55e5815154a1eb90ea352a8258
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unidecode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unidecode/default.nix b/pkgs/development/python-modules/unidecode/default.nix
index 70724bb71b51..7f7341c733d1 100644
--- a/pkgs/development/python-modules/unidecode/default.nix
+++ b/pkgs/development/python-modules/unidecode/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "Unidecode";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2b6aab710c2a1647e928e36d69c21e76b453cd455f4e2621000e54b2a9b8cce8";
+    sha256 = "0zbjdf7svnnvn928fxsr8rcp2rrc7hj78ssg6hi6k5bs71ysjwwd";
   };
 
   LC_ALL="en_US.UTF-8";
