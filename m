From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_libgtkflow:_0.8.0_=E2=86=92_0.10.0?=
Date: Thu, 15 Sep 2022 08:34:30 +0000
Message-ID: <191293.patch.b378e2e6c0ae@nixpkgs.nixlore.dev>
In-Reply-To: <191293@nixpkgs.nixlore.dev>
References: <191293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191293/commits/b378e2e6c0ae06cf170520175edcbe29471bf916
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgtkflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libgtkflow/default.nix b/pkgs/development/libraries/libgtkflow/default.nix
index 3e08f0dee772..78e43d56b9a4 100644
--- a/pkgs/development/libraries/libgtkflow/default.nix
+++ b/pkgs/development/libraries/libgtkflow/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libgtkflow";
-  version = "0.8.0";
+  version = "0.10.0";
 
   src = fetchFromGitea {
     domain = "notabug.org";
     owner = "grindhold";
     repo = pname;
     rev = version;
-    hash = "sha256:1m30rvj5hx3b4cj8lbzrxv4j8lp3hx4jlb8vpf4rh46vc1rdkxpz";
+    hash = "sha256-iTOoga94yjGTowQOM/EvHEDOO9Z3UutPGRgEoI1UWkI=";
   };
 
   nativeBuildInputs = [
