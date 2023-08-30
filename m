From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.manifest-ml: add pythonImportsCheck
Date: Wed, 30 Aug 2023 21:04:17 +0000
Message-ID: <252434.patch.5f1d335782bb@nixpkgs.nixlore.dev>
In-Reply-To: <252434@nixpkgs.nixlore.dev>
References: <252434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252434/commits/5f1d335782bbe70a9ea681ebde469df9672079c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manifest-ml/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/manifest-ml/default.nix b/pkgs/development/python-modules/manifest-ml/default.nix
index 927058c773d53..329f676ef45bc 100644
--- a/pkgs/development/python-modules/manifest-ml/default.nix
+++ b/pkgs/development/python-modules/manifest-ml/default.nix
@@ -99,6 +99,10 @@ buildPythonPackage rec {
     "test_timing"
   ];
 
+  pythonImportsCheck = [
+    "manifest"
+  ];
+
   meta = with lib; {
     description = "Manifest for Prompting Foundation Models";
     homepage = "https://github.com/HazyResearch/manifest";
