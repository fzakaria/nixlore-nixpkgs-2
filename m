From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.annoy: 1.17.0 -> 1.17.1
Date: Tue, 09 Aug 2022 15:13:09 +0000
Message-ID: <185800.patch.9233f74a3c5a@nixpkgs.nixlore.dev>
In-Reply-To: <185800@nixpkgs.nixlore.dev>
References: <185800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185800/commits/9233f74a3c5a2b33bf6b1faed7b2f05e248d5417
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/annoy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
index d5f24492c90a..650fd671843e 100644
--- a/pkgs/development/python-modules/annoy/default.nix
+++ b/pkgs/development/python-modules/annoy/default.nix
@@ -6,12 +6,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.17.0";
+  version = "1.17.1";
   pname = "annoy";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9891e264041d1dcf3af42f67fbb16cb273c5404bc8c869d0915a3087f71d58dd";
+    sha256 = "sha256-vxd9vq+4H2OyrB4SRrHyairMguc7pGY4c00p2CWBIto=";
   };
 
   nativeBuildInputs = [ h5py ];
