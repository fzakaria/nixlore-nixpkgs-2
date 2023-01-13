From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Update pkgs/applications/networking/cluster/eks-node-viewer/default.nix
Date: Fri, 13 Jan 2023 10:26:26 +0000
Message-ID: <210510.patch.1dfa097c7515@nixpkgs.nixlore.dev>
In-Reply-To: <210510@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510/commits/1dfa097c751538938b615bc64e86b9be31e0dbc1
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/eks-node-viewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
index 219f04a22878..6ad53b96066b 100644
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "eks-node-viewer";
-  version = "2022-12-10";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "awslabs";
