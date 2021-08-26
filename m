From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-buildx: fix wrong source hash calculated by r-ryantm
Date: Thu, 26 Aug 2021 15:04:35 +0000
Message-ID: <135808.patch.c2d20d0b5947@nixpkgs.nixlore.dev>
In-Reply-To: <135808@nixpkgs.nixlore.dev>
References: <135808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135808/commits/c2d20d0b5947751c2d3873492eb0ec9b2ddb023e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/buildx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
index 89b6ed483840..242d6b37d764 100644
--- a/pkgs/applications/virtualization/docker/buildx.nix
+++ b/pkgs/applications/virtualization/docker/buildx.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
     owner = "docker";
     repo = "buildx";
     rev = "v${version}";
-    sha256 = "sha256-HaQJAVH8N5wZ7G/LcmGYz3Hph0/pHfEY3KObv18K1qg=";
+    sha256 = "sha256-X/oTL/CfMunGcS3HDoH/g1gZcJWnVU93OkcGC36KuA4=";
   };
 
   vendorSha256 = null;
