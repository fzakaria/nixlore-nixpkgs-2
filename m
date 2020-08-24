From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libseccomp: enable RISC-V architecture
Date: Mon, 24 Aug 2020 11:57:11 +0000
Message-ID: <96172.patch.ae3fe4289703@nixpkgs.nixlore.dev>
In-Reply-To: <96172@nixpkgs.nixlore.dev>
References: <96172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96172/commits/ae3fe42897039e0f8f2e19055f34e93fbe45db48
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 pkgs/development/libraries/libseccomp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
index 7d5ced788826..c33aa76ea2bf 100644
--- a/pkgs/development/libraries/libseccomp/default.nix
+++ b/pkgs/development/libraries/libseccomp/default.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     badPlatforms = [
       "alpha-linux"
-      "riscv64-linux"
-      "riscv32-linux"
       "sparc-linux"
       "sparc64-linux"
     ];
