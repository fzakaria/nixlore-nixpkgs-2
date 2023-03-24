From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.trimesh: 3.21.0 -> 3.21.2
Date: Fri, 24 Mar 2023 20:58:27 +0000
Message-ID: <222951.patch.69cc4d0ce8c5@nixpkgs.nixlore.dev>
In-Reply-To: <222951@nixpkgs.nixlore.dev>
References: <222951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222951/commits/69cc4d0ce8c5b6fc8d2401557aa436363cab5b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 6b0c047df8b5..8dbae7d45e73 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "3.21.0";
+  version = "3.21.2";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KqjDEpAOJKdId0Sn6dR+eUvW55rWKaqkjN4NN+5joJQ=";
+    hash = "sha256-VRPE+1QLKGy5W99ia5BuPNtmH/eoXulApS8n8SdQSaQ=";
   };
 
   propagatedBuildInputs = [ numpy ];
