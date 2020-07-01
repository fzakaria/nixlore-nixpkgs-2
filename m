From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ceph: Add srhb to maintainers
Date: Wed, 01 Jul 2020 08:14:09 +0000
Message-ID: <91919.patch.e1a87078ad22@nixpkgs.nixlore.dev>
In-Reply-To: <91919@nixpkgs.nixlore.dev>
References: <91919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91919/commits/e1a87078ad22d7679dbeff55d985699ea1705fdb
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index e553089917e2..fc8ac971da72 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -177,7 +177,7 @@ in rec {
       homepage = "https://ceph.com/";
       description = "Distributed storage system";
       license = with licenses; [ lgpl21 gpl2 bsd3 mit publicDomain ];
-      maintainers = with maintainers; [ adev ak krav johanot ];
+      maintainers = with maintainers; [ adev ak krav johanot srhb ];
       platforms = [ "x86_64-linux" ];
     };
 
