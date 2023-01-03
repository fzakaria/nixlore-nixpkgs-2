From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] eiwd: 2.5-1 -> 2.6-1
Date: Tue, 03 Jan 2023 04:56:51 +0000
Message-ID: <208844.patch.369134f6a8c8@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/369134f6a8c886c088f6a6d2515ff5c5badb6270
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/eiwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
index ea1b8263c72e..84470b927f5f 100644
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ b/pkgs/os-specific/linux/eiwd/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eiwd";
-  version = "2.5-1";
+  version = "2.6-1";
 
   src = fetchFromGitHub {
     owner = "illiliti";
     repo = "eiwd";
     rev = finalAttrs.version;
-    hash = "sha256-7uGNWarZGdaxaRZ+g/K8H/4BcFrSxr8t0cAL6Lq07sQ=";
+    hash = "sha256-cR+1fL4HjYBgmCRiuwqldPkxZIrz7Ra+XZGwvOVzsAY=";
     fetchSubmodules = true;
   };
 
