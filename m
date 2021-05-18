From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/ceph-csi/default.nix
Date: Tue, 18 May 2021 09:04:59 +0000
Message-ID: <123472.patch.68fe11fc8f4b@nixpkgs.nixlore.dev>
In-Reply-To: <123472@nixpkgs.nixlore.dev>
References: <123472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123472/commits/68fe11fc8f4bdebbbb2baa32b2b0548421cb5472
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph-csi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph-csi/default.nix b/pkgs/tools/filesystems/ceph-csi/default.nix
index d2c644b3bc45..7f468c80964c 100644
--- a/pkgs/tools/filesystems/ceph-csi/default.nix
+++ b/pkgs/tools/filesystems/ceph-csi/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, go, ceph, fetchFromGitHub }:
 
-stdenv.mkDerivation rec{
+stdenv.mkDerivation rec {
   pname = "ceph-csi";
   version = "3.3.1";
 
@@ -31,4 +31,3 @@ stdenv.mkDerivation rec{
     platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
-
