From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.67 -> 0.68
Date: Thu, 24 Mar 2022 01:50:11 +0000
Message-ID: <165539.patch.32e308b77d2e@nixpkgs.nixlore.dev>
In-Reply-To: <165539@nixpkgs.nixlore.dev>
References: <165539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165539/commits/32e308b77d2e7daedd07296d4ce6c1221c5e4fee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/got/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index c62b680b3f59..0df9213daa65 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "got";
-  version = "0.67";
+  version = "0.68";
 
   src = fetchurl {
     url =
       "https://gameoftrees.org/releases/portable/got-portable-${version}.tar.gz";
-    sha256 = "sha256-37Ncljw2tibVRrynDlbxk7d5IS+5QypNFvKIkZ5JvME=";
+    sha256 = "sha256-RlzGgF8oTK8yg/vSrU8zJYVDoBomQFZqxc3Mu7WHSLw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
