From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eks-node-viewer: fix license
Date: Mon, 12 Jun 2023 03:17:54 +0000
Message-ID: <237281.patch.4a5460f3d958@nixpkgs.nixlore.dev>
In-Reply-To: <237281@nixpkgs.nixlore.dev>
References: <237281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237281/commits/4a5460f3d95855a4075a6df3e5ca2977eee899b5
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/eks-node-viewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
index 044d2d255169..f87236c4aea7 100644
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
     description = "Tool to visualize dynamic node usage within a cluster";
     homepage = "https://github.com/awslabs/eks-node-viewer";
     changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${version}";
-    license = licenses.afl20;
+    license = licenses.asl20;
     maintainers = [ maintainers.ivankovnatsky ];
   };
 }
