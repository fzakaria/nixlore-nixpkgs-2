From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freeipa: use 'pkg-config' instead of 'pkgconfig' alias
Date: Fri, 31 Mar 2023 05:35:51 +0000
Message-ID: <224026.patch.92b434f89b2e@nixpkgs.nixlore.dev>
In-Reply-To: <224026@nixpkgs.nixlore.dev>
References: <224026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224026/commits/92b434f89b2efbd746d5dee907ac57714be5b2e5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/freeipa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index 6a6b6622f7b2..27a44463e3d0 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchurl
-, pkgconfig
+, pkg-config
 , autoconf
 , automake
 , kerberos
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     sasl
     curl
     xmlrpc_c
-    pkgconfig
+    pkg-config
     ding-libs
     p11-kit
     python3
