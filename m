From: "Christoph Bauer" <mail@christoph-bauer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonpickle: 1.2 -> 1.3
Date: Sun, 14 Jun 2020 06:36:59 +0000
Message-ID: <90283.patch.f60f52a226ca@nixpkgs.nixlore.dev>
In-Reply-To: <90283@nixpkgs.nixlore.dev>
References: <90283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90283/commits/f60f52a226caaeef7a61887ac021b7fca847946a
X-GitHub-Login: chrbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonpickle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpickle/default.nix b/pkgs/development/python-modules/jsonpickle/default.nix
index 528287028a22..d66a41736660 100644
--- a/pkgs/development/python-modules/jsonpickle/default.nix
+++ b/pkgs/development/python-modules/jsonpickle/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "jsonpickle";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "16xj4r31pnd90slax5mmd5wps5s73wp9mn6sy9nhkl5ih7bj5sfk";
+    sha256 = "158x85dp5y61j7bshp1b0fbpzbq0f4jfyab6z3iz92p21awa5g3i";
   };
 
   checkInputs = [ pytest ];
