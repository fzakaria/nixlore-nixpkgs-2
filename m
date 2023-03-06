From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conform: 0.1.0-alpha.26 -> 0.1.0-alpha.27
Date: Mon, 06 Mar 2023 21:41:29 +0000
Message-ID: <219891.patch.8119ccf40044@nixpkgs.nixlore.dev>
In-Reply-To: <219891@nixpkgs.nixlore.dev>
References: <219891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219891/commits/8119ccf40044c1a8fc6a885e3f99c7bcf35ff021
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/siderolabs/conform/releases/tag/v0.1.0-alpha.27
---
 pkgs/applications/version-management/conform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/conform/default.nix b/pkgs/applications/version-management/conform/default.nix
index 5905b6e4d1ba..c60a855ced28 100644
--- a/pkgs/applications/version-management/conform/default.nix
+++ b/pkgs/applications/version-management/conform/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "conform";
-  version = "0.1.0-alpha.26";
+  version = "0.1.0-alpha.27";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "conform";
     rev = "v${version}";
-    sha256 = "sha256-+VOwQE2uhoQ4sSXa/SVbyjLn9An08D4GQHxxDRRuXks=";
+    sha256 = "sha256-lIXkflWQcUcmRDX9iSszFLKpI8nSgkCCB2+GQn07+DM=";
   };
   vendorSha256 = "sha256-Oigt7tAK4jhBQtfG1wdLHqi11NWu6uJn5fmuqTmR76E=";
 
