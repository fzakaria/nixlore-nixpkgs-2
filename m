From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lammps-mpi: 30Sep2026_update1 -> 30Sep2026_update2
Date: Sun, 13 Dec 2026 08:03:30 +0000
Message-ID: <601737.patch.aeeacb0b0325@nixpkgs.nixlore.dev>
In-Reply-To: <601737@nixpkgs.nixlore.dev>
References: <601737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601737/commits/aeeacb0b0325eceb3cfca5c23e1a49b6f1b4ea56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 8a3df52be115..5a7023a120ba 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -55,7 +55,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "30Sep2026_update1";
+  version = "30Sep2026_update2";
   pname = "lammps";
 
   __structuredAttrs = true;
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lammps";
     repo = "lammps";
     tag = "stable_${finalAttrs.version}";
-    hash = "sha256-7WSHwQm09YkVXs0bMNs7bvrcSDD1lAk9GWkMCRlqFQE=";
+    hash = "sha256-+pQwtQ2rd7CQoqewkxeVBYaAnDdvsoqz519+ET8LWg0=";
   };
   preConfigure = ''
     cd cmake
