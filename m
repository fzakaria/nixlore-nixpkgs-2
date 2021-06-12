From: "Josh Rickmar" <jrick@companyzero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mg: 6.8.1 -> 6.9
Date: Sat, 12 Jun 2021 17:58:26 +0000
Message-ID: <126694.patch.9b6bbdb493ac@nixpkgs.nixlore.dev>
In-Reply-To: <126694@nixpkgs.nixlore.dev>
References: <126694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126694/commits/9b6bbdb493ac964b57d7bbfaa222182ac1b51252
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
index ea5e162fdde7..4cb1c1e553d7 100644
--- a/pkgs/applications/editors/mg/default.nix
+++ b/pkgs/applications/editors/mg/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mg";
-  version = "6.8.1";
+  version = "6.9";
 
   src = fetchFromGitHub {
     owner = "ibara";
     repo = "mg";
-    rev = "mg-6.8.1";
-    sha256 = "0fyqyi5sag13jx8bc22bvkgybddvsr0wdili9ikxnpnqg2w84fx7";
+    rev = "mg-6.9";
+    sha256 = "1w49yb9v1657rv1w5w7rc9ih1d2vzv6ym3mzhf2wgmh04pdm6hid";
   };
 
   enableParallelBuilding = true;
