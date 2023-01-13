From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Update pkgs/applications/networking/cluster/eks-node-viewer/default.nix
Date: Fri, 13 Jan 2023 10:26:22 +0000
Message-ID: <210510.patch.8b79e651234b@nixpkgs.nixlore.dev>
In-Reply-To: <210510@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510/commits/8b79e651234be788c8b022590957902d08229ca1
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../applications/networking/cluster/eks-node-viewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
index 01b15fe8a0d6..179c6d8a93d8 100644
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "eks-node-viewer";
-  version = "6a915ff6c89b00d5e8ff90e3fe0ce65dd12eca17";
+  version = "2022-12-10";
 
   src = fetchFromGitHub {
     owner = "awslabs";
