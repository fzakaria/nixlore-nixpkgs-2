From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pims: 0.5 -> 0.6.0
Date: Mon, 02 May 2022 10:15:35 +0000
Message-ID: <171228.patch.e5cd0b86b1ff@nixpkgs.nixlore.dev>
In-Reply-To: <171228@nixpkgs.nixlore.dev>
References: <171228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171228/commits/e5cd0b86b1ff8ddb45eb4438f310c6c2624ab560
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pims/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pims/default.nix b/pkgs/development/python-modules/pims/default.nix
index 2f9fbdccd550..d331bf372bbc 100644
--- a/pkgs/development/python-modules/pims/default.nix
+++ b/pkgs/development/python-modules/pims/default.nix
@@ -10,12 +10,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.5";
+  version = "0.6.0";
   pname = "PIMS";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a02cdcbb153e2792042fb0bae7df4f30878bbba1f2d176114a87ee0dc18715a0";
+    sha256 = "sha256-EQJ0LWQsi4rMcQ011QK11whe4SiMNhg3PvjEcgMLxoM=";
   };
 
   checkInputs = [ nose ];
