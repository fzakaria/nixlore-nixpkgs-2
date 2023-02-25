From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbird-ui: 0.13.0 -> 0.14.0
Date: Sat, 25 Feb 2023 13:44:03 +0000
Message-ID: <218249.patch.1c21d6a3708d@nixpkgs.nixlore.dev>
In-Reply-To: <218249@nixpkgs.nixlore.dev>
References: <218249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218249/commits/1c21d6a3708d8a92bf05f89e1492ece204022b69
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c07e4e2a06fcb97e8cf0176bee675f659ad8b5ca)
---
 pkgs/tools/networking/netbird/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index 4301f606a402..1f2ca4e6cd3e 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -14,16 +14,16 @@ let
 in
 buildGoModule rec {
   pname = "netbird";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Afj2pllGPL86hhSNDSbvO+GkA62CI8V5dnUa0mjEMCg=";
+    sha256 = "sha256-l0CCyBJkKP3ya1DYfPWF8KIgIVL8Lk5L0+z3rOKdaNM=";
   };
 
-  vendorHash = "sha256-3uEcb0nVHrfHZTZ/j/9l6zR1zMfLR0mVaN/Hydyam4Q=";
+  vendorHash = "sha256-JlvCUVhAkloIrqFhyAVkU897ob8YLvmi7mNrXBE6w2Y=";
 
   nativeBuildInputs = [ installShellFiles ] ++ lib.optional ui pkg-config;
 
