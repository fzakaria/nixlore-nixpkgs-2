From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/helm-dashboard/default.nix
Date: Thu, 11 May 2023 14:06:23 +0000
Message-ID: <231299.patch.742def18cf9a@nixpkgs.nixlore.dev>
In-Reply-To: <231299@nixpkgs.nixlore.dev>
References: <231299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231299/commits/742def18cf9a7b2375bf2185534c72e487b0c2f4
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm-dashboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm-dashboard/default.nix b/pkgs/applications/networking/cluster/helm-dashboard/default.nix
index e8e676d0bb46..0a32c69c5009 100644
--- a/pkgs/applications/networking/cluster/helm-dashboard/default.nix
+++ b/pkgs/applications/networking/cluster/helm-dashboard/default.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-LJVL20CsDxaAJ/qS+2P7Pv/jhyRO6WAmhGLCR9CmQKE=";
 
-  # # disable tests that require internet access
+  # tests require internet access
   doCheck = false;
 
   ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
