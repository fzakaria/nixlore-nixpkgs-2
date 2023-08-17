From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] cloud-hypervisor: 32.0 -> 32.1
Date: Thu, 17 Aug 2023 19:18:46 +0000
Message-ID: <249797.patch.a464ef6bdb3f@nixpkgs.nixlore.dev>
In-Reply-To: <249797@nixpkgs.nixlore.dev>
References: <249797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249797/commits/a464ef6bdb3f518b25ed329701b15b597736cc43
X-GitHub-Login: aCeTotal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked that there are no changes to git deps.
---
 pkgs/applications/virtualization/cloud-hypervisor/Cargo.lock  | 2 +-
 pkgs/applications/virtualization/cloud-hypervisor/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/cloud-hypervisor/Cargo.lock b/pkgs/applications/virtualization/cloud-hypervisor/Cargo.lock
index c93ebc0740ef..bb02da011d7a 100644
--- a/pkgs/applications/virtualization/cloud-hypervisor/Cargo.lock
+++ b/pkgs/applications/virtualization/cloud-hypervisor/Cargo.lock
@@ -179,7 +179,7 @@ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
 
 [[package]]
 name = "cloud-hypervisor"
-version = "32.0.0"
+version = "32.1.0"
 dependencies = [
  "anyhow",
  "api_client",
diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
index 7cd3e00f3d33..1727b8a6827b 100644
--- a/pkgs/applications/virtualization/cloud-hypervisor/default.nix
+++ b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cloud-hypervisor";
-  version = "32.0";
+  version = "32.1";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = pname;
     rev = "v${version}";
-    sha256 = "aSBzbxL9TOYVQUZBgHI8GHELfx9avRDHh/MWmN+/nY0=";
+    sha256 = "JwsPZrCZZyp9gz/V1KEvLGbRHYMGaQS6zFH8GMLjceI=";
   };
 
   cargoLock = {
