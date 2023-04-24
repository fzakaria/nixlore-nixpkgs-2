From: "Sebastian Ullrich" <sebasti@nullri.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elan: 1.4.2 -> 1.4.4
Date: Mon, 24 Apr 2023 15:02:59 +0000
Message-ID: <227969.patch.893501b1626f@nixpkgs.nixlore.dev>
In-Reply-To: <227969@nixpkgs.nixlore.dev>
References: <227969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227969/commits/893501b1626f6eacdf89c0443aed0584e1517eac
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/elan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/elan/default.nix b/pkgs/applications/science/logic/elan/default.nix
index 95286443bd41..fb040bbf884b 100644
--- a/pkgs/applications/science/logic/elan/default.nix
+++ b/pkgs/applications/science/logic/elan/default.nix
@@ -3,16 +3,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "elan";
-  version = "1.4.2";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "elan";
     rev = "v${version}";
-    sha256 = "1aq06d66y622n0bbd57dx8s0ajz6cdv1vzaz25wvi4i62sg4x21x";
+    hash = "sha256-lx8vcdY7SfL5zPExwk5JqaDjVkf/QVjRNHHv7/u6Lwo=";
   };
 
-  cargoSha256 = "sha256-RzeewQzsV5F5E0xwJF1MpzzQ8usyfQjzlDInOJqZdO8=";
+  cargoHash = "sha256-TCz8LxBl/RvqNbSmY6FHMwmW6JpMFfVpD778/FnB/NU=";
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
 
