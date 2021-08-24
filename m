From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2: link to upstream makefile for vector35-arch-arm64 hash
Date: Tue, 24 Aug 2021 17:41:46 +0000
Message-ID: <135579.patch.b6a5c45cc1f5@nixpkgs.nixlore.dev>
In-Reply-To: <135579@nixpkgs.nixlore.dev>
References: <135579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135579/commits/b6a5c45cc1f506a422ff237c44687fdff2f42bc1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 1c7c290405fc..198ce101bf56 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -27,8 +27,7 @@
 }:
 
 let
-  # FIXME: how to keep this up-to-date
-  # https://github.com/radareorg/vector35-arch-arm64/
+  # FIXME: Compare revision with https://github.com/radareorg/radare2/blob/master/libr/asm/arch/arm/v35arm64/Makefile#L20
   arm64 = fetchFromGitHub {
     owner = "radareorg";
     repo = "vector35-arch-arm64";
