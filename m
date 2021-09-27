From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.curtsies: 0.3.5 -> 0.3.6
Date: Mon, 27 Sep 2021 02:02:27 +0000
Message-ID: <139589.patch.c3ec1956fb30@nixpkgs.nixlore.dev>
In-Reply-To: <139589@nixpkgs.nixlore.dev>
References: <139589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139589/commits/c3ec1956fb306570a6735770747fc46944d5c5df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curtsies/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
index 7b34884e26e2..9f6f6f593bf6 100644
--- a/pkgs/development/python-modules/curtsies/default.nix
+++ b/pkgs/development/python-modules/curtsies/default.nix
@@ -2,10 +2,10 @@
 
 buildPythonPackage rec {
   pname = "curtsies";
-  version = "0.3.5";
+  version = "0.3.6";
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1g8dwafx4vx06isjkn28r3cwb0hw1bv67lgygaz34yk66lrzz1x5";
+    sha256 = "ffe52cb5a0d87e914574418816b34965085db8f6cffd8951ec227bd7deec738f";
   };
 
   propagatedBuildInputs = [ blessings cwcwidth ]
