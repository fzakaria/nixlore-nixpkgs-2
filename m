From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube3d: 3.3.0 -> 3.4.0
Date: Mon, 07 Dec 2020 12:43:26 +0000
Message-ID: <106170.patch.4f1ece1b2c50@nixpkgs.nixlore.dev>
In-Reply-To: <106170@nixpkgs.nixlore.dev>
References: <106170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106170/commits/4f1ece1b2c50a7134c962cac4027e359168101d2
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kube3d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index 9163347d7b22..a97bf509fe46 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -1,11 +1,11 @@
 { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 let
-  k3sVersion = "1.19.3-k3s3";
+  k3sVersion = "1.19.4-k3s1";
 in
 buildGoModule rec {
   pname = "kube3d";
-  version = "3.3.0";
+  version = "3.4.0";
 
   excludedPackages = "tools";
 
@@ -13,7 +13,7 @@ buildGoModule rec {
     owner = "rancher";
     repo = "k3d";
     rev = "v${version}";
-    sha256 = "1pq5x4fyn98f01mzfjv335gx29c61zd85qc5vhx9rk27hi825ima";
+    sha256 = "1fisbzv786n841pagy7zbanll7k1g5ib805j9azs2s30cfhvi08b";
   };
 
   vendorSha256 = null;
