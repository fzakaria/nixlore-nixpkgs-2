From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.trimesh: 3.9.39 -> 3.9.40
Date: Wed, 05 Jan 2022 04:09:26 +0000
Message-ID: <153546.patch.0f98a7d2d7ef@nixpkgs.nixlore.dev>
In-Reply-To: <153546@nixpkgs.nixlore.dev>
References: <153546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153546/commits/0f98a7d2d7efcbabab0933b0220dc1937068f054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 3c2abb8e1445..9c8818dd11bc 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "3.9.39";
+  version = "3.9.40";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2fe246ff69267a1e8cdfcf962d4eddad5d748f744e4095c94711b68da73e29d2";
+    sha256 = "321005b498361548ce2e048f8499a347d8f38c75ff9f74cee7b118c84b0c41d4";
   };
 
   propagatedBuildInputs = [ numpy ];
