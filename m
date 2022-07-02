From: "Benjamin Koch" <bbbsnowball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfpgaloader: 0.6.0 -> 0.8.0
Date: Sat, 02 Jul 2022 16:04:26 +0000
Message-ID: <179919.patch.388dfb39f520@nixpkgs.nixlore.dev>
In-Reply-To: <179919@nixpkgs.nixlore.dev>
References: <179919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179919/commits/388dfb39f520f32a50f4f38ac1d9d66bf01a1c8a
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/fpga/openfpgaloader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/embedded/fpga/openfpgaloader/default.nix b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
index 27d343e75221..5256cf5cf135 100644
--- a/pkgs/development/embedded/fpga/openfpgaloader/default.nix
+++ b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openfpgaloader";
-  version = "0.6.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "trabucayre";
     repo = "openFPGALoader";
     rev = "v${version}";
-    sha256 = "sha256-gPRBHy7WVra4IlGvzrhNqbEbOQtYtUC+zQ+SnJTMvRA=";
+    sha256 = "sha256-8AP4EJ+msOf1lstahyOyalI5dtS2ri7djN4zdN36Kfg=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
