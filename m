From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.rdflib-jsonld: 0.5.0 -> 0.6.2
Date: Tue, 05 Oct 2021 16:39:40 +0000
Message-ID: <140642.patch.7ae5d06f096e@nixpkgs.nixlore.dev>
In-Reply-To: <140642@nixpkgs.nixlore.dev>
References: <140642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140642/commits/7ae5d06f096e461997eb92f63781328d75556d20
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
