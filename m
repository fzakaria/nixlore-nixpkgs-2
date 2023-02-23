From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: restrict platform to linux
Date: Thu, 23 Feb 2023 14:16:07 +0000
Message-ID: <217850.patch.e0b052779455@nixpkgs.nixlore.dev>
In-Reply-To: <217850@nixpkgs.nixlore.dev>
References: <217850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217850/commits/e0b052779455733fb5d2c795d2441820794fa6e6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @bryanasdev000
---
 pkgs/applications/networking/cluster/kaniko/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kaniko/default.nix b/pkgs/applications/networking/cluster/kaniko/default.nix
index 019d7999c417..ace2d3dee355 100644
--- a/pkgs/applications/networking/cluster/kaniko/default.nix
+++ b/pkgs/applications/networking/cluster/kaniko/default.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
     description = "A tool to build container images from a Dockerfile, inside a container or Kubernetes cluster";
     homepage = "https://github.com/GoogleContainerTools/kaniko";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.superherointj ];
     mainProgram = "executor";
   };
