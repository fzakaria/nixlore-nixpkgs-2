From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pods: 1.2.0 -> 1.2.1
Date: Fri, 26 May 2023 21:11:46 +0000
Message-ID: <234302.patch.3a3242d04646@nixpkgs.nixlore.dev>
In-Reply-To: <234302@nixpkgs.nixlore.dev>
References: <234302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234302/commits/3a3242d0464646ccab18afae2c2cfacdf6738d1e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marhkb/pods/compare/v1.2.0...v1.2.1

Changelog: https://github.com/marhkb/pods/releases/tag/v1.2.1
---
 pkgs/applications/virtualization/pods/Cargo.lock  | 2 +-
 pkgs/applications/virtualization/pods/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/pods/Cargo.lock b/pkgs/applications/virtualization/pods/Cargo.lock
index 114a54da2418..a900b2bafb2c 100644
--- a/pkgs/applications/virtualization/pods/Cargo.lock
+++ b/pkgs/applications/virtualization/pods/Cargo.lock
@@ -1672,7 +1672,7 @@ dependencies = [
 
 [[package]]
 name = "pods"
-version = "1.2.0"
+version = "1.2.1"
 dependencies = [
  "anyhow",
  "ashpd",
diff --git a/pkgs/applications/virtualization/pods/default.nix b/pkgs/applications/virtualization/pods/default.nix
index e2275aea55f4..4c8e0cc3961e 100644
--- a/pkgs/applications/virtualization/pods/default.nix
+++ b/pkgs/applications/virtualization/pods/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pods";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "marhkb";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-BCsieVMH2G2vT/ohrVyeIkwO9Ud0N5rXpIQj5mL9L2g=";
+    sha256 = "sha256-xi9PmgSINW64vl1skQFjkTqnC6Dfty9eVFVFmMy9K9E=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
