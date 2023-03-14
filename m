From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygltf: 2.8.3 -> 2.8.8
Date: Tue, 14 Mar 2023 12:59:28 +0000
Message-ID: <221168.patch.05f95bf972a7@nixpkgs.nixlore.dev>
In-Reply-To: <221168@nixpkgs.nixlore.dev>
References: <221168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221168/commits/05f95bf972a7ec2446c86f10dc49668832c9e6b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tinygltf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tinygltf/default.nix b/pkgs/development/libraries/tinygltf/default.nix
index fa9d79aed1a7..422d43d25e94 100644
--- a/pkgs/development/libraries/tinygltf/default.nix
+++ b/pkgs/development/libraries/tinygltf/default.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.8.3";
+  version = "2.8.8";
   pname = "tinygltf";
 
   src = fetchFromGitHub {
     owner = "syoyo";
     repo = "tinygltf";
     rev = "v${version}";
-    sha256 = "sha256-6rfC5nXGseXtqh2IonZto+DM8ZV/t5U1ulZ3GFHwoeg=";
+    sha256 = "sha256-pWb1ZIleHyWE304kHQpm0dpfas8yMOvtP4lQNDelZa8=";
   };
 
   nativeBuildInputs = [ cmake ];
