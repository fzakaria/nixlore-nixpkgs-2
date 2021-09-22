From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.nltk: 3.6.2 -> 3.6.3
Date: Wed, 22 Sep 2021 23:28:27 +0000
Message-ID: <139034.patch.4ad87fd6fac9@nixpkgs.nixlore.dev>
In-Reply-To: <139034@nixpkgs.nixlore.dev>
References: <139034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139034/commits/4ad87fd6fac947b5a410dd5d71c248f28f2b030c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nltk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index 253ac874ea12..15a5e303123b 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -6,13 +6,13 @@
 }:
 
 buildPythonPackage rec {
-  version = "3.6.2";
+  version = "3.6.3";
   pname = "nltk";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "57d556abed621ab9be225cc6d2df1edce17572efb67a3d754630c9f8381503eb";
+    sha256 = "5db64a976e88cef0db9200c7f25aeceba8a86efbe09cc824f01a6d3163f7e937";
   };
 
   propagatedBuildInputs = [
