From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/applications/networking/cluster/eks-node-viewer/default.nix
Date: Fri, 13 Jan 2023 10:26:25 +0000
Message-ID: <210510.patch.8115e8f89771@nixpkgs.nixlore.dev>
In-Reply-To: <210510@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510/commits/8115e8f89771b4e4ad6300761d2c1bb78a2a88c9
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/eks-node-viewer/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
index b5ffd5ee865c..219f04a22878 100644
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
@@ -16,7 +16,6 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool to visualize dynamic node usage within a cluster";
     homepage = "https://github.com/awslabs/eks-node-viewer";
-    changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${version}";
     license = licenses.afl20;
     maintainers = [ maintainers.ivankovnatsky ];
   };
