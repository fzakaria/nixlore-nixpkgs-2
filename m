From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.rdflib-jsonld: 0.5.0 -> 0.6.2
Date: Sat, 18 Sep 2021 10:21:28 +0000
Message-ID: <138400.patch.3f9cda217097@nixpkgs.nixlore.dev>
In-Reply-To: <138400@nixpkgs.nixlore.dev>
References: <138400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138400/commits/3f9cda2170974eb4615fa8bbc83262b230552e8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rdflib-jsonld/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
index 9a0b02c329f7..3872ef5d2fe5 100644
--- a/pkgs/development/python-modules/rdflib-jsonld/default.nix
+++ b/pkgs/development/python-modules/rdflib-jsonld/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "rdflib-jsonld";
-  version = "0.5.0";
+  version = "0.6.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4f7d55326405071c7bce9acf5484643bcb984eadb84a6503053367da207105ed";
+    sha256 = "107cd3019d41354c31687e64af5e3fd3c3e3fa5052ce635f5ce595fd31853a63";
   };
 
   nativeBuildInputs = [ nose ];
