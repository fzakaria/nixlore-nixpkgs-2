From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mulpyplexer: 0.08 -> 0.09
Date: Tue, 12 Jan 2021 09:20:23 +0000
Message-ID: <109095.patch.dee9cee67d31@nixpkgs.nixlore.dev>
In-Reply-To: <109095@nixpkgs.nixlore.dev>
References: <109095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109095/commits/dee9cee67d31df65306f2fd83f97bc4a33d634f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mulpyplexer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mulpyplexer/default.nix b/pkgs/development/python-modules/mulpyplexer/default.nix
index 5722938a83f0..ee27dc20766d 100644
--- a/pkgs/development/python-modules/mulpyplexer/default.nix
+++ b/pkgs/development/python-modules/mulpyplexer/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "mulpyplexer";
-  version = "0.08";
+  version = "0.09";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1zn5d1vyhfjp8x9z5mr9gv8m8gmi3s3jv3kqb790xzi1kqi0p4ya";
+    sha256 = "0c5xzci1djy1yi9hxxh8g67l6ms8r7ad7ja20pv8hfbdysdrwkhl";
   };
 
   # Project has no tests
