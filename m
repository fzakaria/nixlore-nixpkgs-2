From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greybird: 3.22.15 -> 3.23.0
Date: Wed, 23 Mar 2022 16:17:19 +0000
Message-ID: <165468.patch.cffe3c3aa3c4@nixpkgs.nixlore.dev>
In-Reply-To: <165468@nixpkgs.nixlore.dev>
References: <165468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165468/commits/cffe3c3aa3c4374dbf0b7a4e7c31f989a8cbefbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/greybird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/greybird/default.nix b/pkgs/data/themes/greybird/default.nix
index 06496ea9be14..605612c65a0e 100644
--- a/pkgs/data/themes/greybird/default.nix
+++ b/pkgs/data/themes/greybird/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "greybird";
-  version = "3.22.15";
+  version = "3.23.0";
 
   src = fetchFromGitHub {
     owner = "shimmerproject";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1fk66fxy2lif9ngazlgkpsziw216i4b1ld2zm97cadf7n97376g9";
+    sha256 = "sha256-G83joKKAX8AtnxrstfagAzaxkJNw/x9bZy76lrdZ/u8=";
   };
 
   nativeBuildInputs = [
