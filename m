From: "Berry Phillips" <berryphillips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: add berryp as maintainer
Date: Sun, 31 Jul 2022 12:46:17 +0000
Message-ID: <184211.patch.56a0b09f9bae@nixpkgs.nixlore.dev>
In-Reply-To: <184211@nixpkgs.nixlore.dev>
References: <184211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184211/commits/56a0b09f9bae3c232ea504351cf92d9f11da47a5
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/vcluster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/vcluster/default.nix b/pkgs/applications/networking/cluster/vcluster/default.nix
index 18ca0709af57..aed84153d2d6 100644
--- a/pkgs/applications/networking/cluster/vcluster/default.nix
+++ b/pkgs/applications/networking/cluster/vcluster/default.nix
@@ -40,6 +40,6 @@ buildGoModule rec {
     downloadPage = "https://github.com/loft-sh/vcluster";
     homepage = "https://www.vcluster.com/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ peterromfeldhk ];
+    maintainers = with maintainers; [ peterromfeldhk berryp ];
   };
 }
