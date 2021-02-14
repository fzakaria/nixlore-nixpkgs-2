From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
Date: Sun, 14 Feb 2021 08:11:57 +0000
Message-ID: <113093.patch.57481c94079a@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093/commits/57481c94079a47d3ca6d28fa21cf1e6e88fdbcb8
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../linux/mbp-modules/mbp2018-bridge-drv/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
index c2d6130623a2..204f21a5e9ee 100644
--- a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
+++ b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, kernel, fetchFromGitHub, }:
 
 stdenv.mkDerivation rec {
-  name = "mbp2018-bridge-drv";
+  pname = "mbp2018-bridge-drv";
   version = "b43fcc069da73e051072fde24af4014c9c487286";
 
   src = fetchFromGitHub {
