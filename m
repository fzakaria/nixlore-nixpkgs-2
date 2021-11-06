From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schema-salad: fix for rdflib 6
Date: Sat, 06 Nov 2021 00:11:41 +0000
Message-ID: <144818.patch.df371addaf8e@nixpkgs.nixlore.dev>
In-Reply-To: <144818@nixpkgs.nixlore.dev>
References: <144818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144818/commits/df371addaf8ebfbec1be049940d1bfad465d244f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/common-workflow-language/schema_salad/commit/3aa5aa153a00d8042e495c494ea1fd86cf572bfb
---
 pkgs/development/python-modules/schema-salad/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index a1771466cea0..c3445c1d3ad9 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -6,7 +6,6 @@
 , lockfile
 , mistune
 , rdflib
-, rdflib-jsonld
 , ruamel-yaml
 , pytestCheckHook
 , pythonOlder
@@ -29,7 +28,6 @@ buildPythonPackage rec {
     lockfile
     mistune
     rdflib
-    rdflib-jsonld
     ruamel-yaml
   ];
 
