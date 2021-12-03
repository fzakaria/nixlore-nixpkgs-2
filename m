From: "Tristan" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-containers: fix imageFile example
Date: Fri, 03 Dec 2021 07:49:32 +0000
Message-ID: <148392.patch.91a9f2f89731@nixpkgs.nixlore.dev>
In-Reply-To: <148392@nixpkgs.nixlore.dev>
References: <148392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148392/commits/91a9f2f89731098bfcf203887dae810a11de9d33
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 24573bba4800..5af9baff8bc1 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -28,7 +28,7 @@ let
             You still need to set the <literal>image</literal> attribute, as it
             will be used as the image name for docker to start a container.
           '';
-          example = literalExpression "pkgs.dockerTools.buildDockerImage {...};";
+          example = literalExpression "pkgs.dockerTools.buildImage {...};";
         };
 
         login = {
