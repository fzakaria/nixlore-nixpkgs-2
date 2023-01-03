From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] eiwd: 2.4-1 -> 2.5-1
Date: Tue, 03 Jan 2023 04:56:50 +0000
Message-ID: <208844.patch.7c1fecd7635f@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/7c1fecd7635f6893f2f1ca68d82aabb0f519dcd3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/eiwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
index a28f169dc93e..ea1b8263c72e 100644
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ b/pkgs/os-specific/linux/eiwd/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eiwd";
-  version = "2.4-1";
+  version = "2.5-1";
 
   src = fetchFromGitHub {
     owner = "illiliti";
     repo = "eiwd";
     rev = finalAttrs.version;
-    hash = "sha256-PEqgjvd14IFJyKtJ0mWz8Bwba7R+oLTXm+vY5IrA8Ac=";
+    hash = "sha256-7uGNWarZGdaxaRZ+g/K8H/4BcFrSxr8t0cAL6Lq07sQ=";
     fetchSubmodules = true;
   };
 
