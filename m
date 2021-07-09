From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.geographiclib: 1.50 -> 1.52
Date: Fri, 09 Jul 2021 20:13:22 +0000
Message-ID: <129791.patch.5fbb6f98a50c@nixpkgs.nixlore.dev>
In-Reply-To: <129791@nixpkgs.nixlore.dev>
References: <129791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129791/commits/5fbb6f98a50cbffe36fa8ddf49a47bd27bfb1a19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geographiclib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geographiclib/default.nix b/pkgs/development/python-modules/geographiclib/default.nix
index 5167b9866049..cb13d89a76db 100644
--- a/pkgs/development/python-modules/geographiclib/default.nix
+++ b/pkgs/development/python-modules/geographiclib/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "geographiclib";
-  version = "1.50";
+  version = "1.52";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0cn6ap5fkh3mkfa57l5b44z3gvz7j6lpmc9rl4g2jny2gvp4dg8j";
+    sha256 = "sha256-rEANZyuJVLAwa8qJCwiLuLoqdX3IEzzKC4ePNLM7J0A=";
   };
 
   meta = with lib; {
@@ -18,5 +18,4 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ va1entin ];
   };
-
 }
