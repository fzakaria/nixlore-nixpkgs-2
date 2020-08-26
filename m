From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: disable RISC-V 32bit architecture
Date: Wed, 26 Aug 2020 06:37:40 +0000
Message-ID: <96337.patch.a3af2bb9acf6@nixpkgs.nixlore.dev>
In-Reply-To: <96337@nixpkgs.nixlore.dev>
References: <96337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96337/commits/a3af2bb9acf6a590aac92e4fa6e2bd8f01988824
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 pkgs/development/libraries/libseccomp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
index c33aa76ea2bf..ebaf43e76814 100644
--- a/pkgs/development/libraries/libseccomp/default.nix
+++ b/pkgs/development/libraries/libseccomp/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     badPlatforms = [
       "alpha-linux"
+      "riscv32-linux"
       "sparc-linux"
       "sparc64-linux"
     ];
