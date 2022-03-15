From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ndspy: 3.0.0 -> 4.0.0
Date: Tue, 15 Mar 2022 20:22:02 +0000
Message-ID: <164310.patch.28cd6b7b2367@nixpkgs.nixlore.dev>
In-Reply-To: <164310@nixpkgs.nixlore.dev>
References: <164310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164310/commits/28cd6b7b23674845cd146229b134365cf261a00e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ndspy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
index 9c4d91df9d65..f7bb4a5edc3d 100644
--- a/pkgs/development/python-modules/ndspy/default.nix
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "ndspy";
-  version = "3.0.0";
+  version = "4.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1s0i81gspas22bjwk9vhy3x5sw1svyybk7c2j1ixc77drr9ym20a";
+    sha256 = "sha256-3lNnbiYu2IFRUmxPURj6m+qoowGFXTLP3GI+S9beKZE=";
   };
 
   propagatedBuildInputs = [ crcmod ];
