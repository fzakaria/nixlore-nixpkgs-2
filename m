From: "Alex Brandt" <alunduil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs-replicate: remove meta.broken = true
Date: Wed, 28 Oct 2020 20:16:13 +0000
Message-ID: <101970.patch.da4402e97a5d@nixpkgs.nixlore.dev>
In-Reply-To: <101970@nixpkgs.nixlore.dev>
References: <101970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101970/commits/da4402e97a5d39c99792b4605a39ca999891a098
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/zfs-replicate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index 165ebd3564a2..782133fd8d7b 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -34,7 +34,6 @@ buildPythonApplication rec {
   '';
 
   meta = with stdenv.lib; {
-    broken = true;
     homepage = "https://github.com/alunduil/zfs-replicate";
     description = "ZFS Snapshot Replication";
     license = licenses.bsd2;
