From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.trimesh: 3.20.2 -> 3.21.0
Date: Fri, 24 Mar 2023 20:58:26 +0000
Message-ID: <222951.patch.f31c0d7f9e03@nixpkgs.nixlore.dev>
In-Reply-To: <222951@nixpkgs.nixlore.dev>
References: <222951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222951/commits/f31c0d7f9e03b911d225eec1021b9b1573882c6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index a8614aa5bba9..6b0c047df8b5 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "3.20.2";
+  version = "3.21.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6tSrWovgVTEccDelUFrw8E1ghyiPmUsEASW8kGPUBhM=";
+    hash = "sha256-KqjDEpAOJKdId0Sn6dR+eUvW55rWKaqkjN4NN+5joJQ=";
   };
 
   propagatedBuildInputs = [ numpy ];
