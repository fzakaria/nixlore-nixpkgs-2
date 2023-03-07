From: "Filippos Tsimas" <filippos.tsimas@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffado: 2.4.3 -> 2.4.7
Date: Tue, 07 Mar 2023 13:44:09 +0000
Message-ID: <219988.patch.2acbdc41e9c7@nixpkgs.nixlore.dev>
In-Reply-To: <219988@nixpkgs.nixlore.dev>
References: <219988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219988/commits/2acbdc41e9c7ba55d2d876ab15039ce49e13bf8d
X-GitHub-Login: ftsimas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 8f58f1c2d045..3d44ad813a69 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -24,11 +24,11 @@ let
 in
 mkDerivation rec {
   pname = "ffado";
-  version = "2.4.3";
+  version = "2.4.7";
 
   src = fetchurl {
     url = "http://www.ffado.org/files/libffado-${version}.tgz";
-    sha256 = "08bygzv1k6ai0572gv66h7gfir5zxd9klfy74z2pxqp6s5hms58r";
+    sha256 = "0vsn3y52g6f77lqh9qfkd7dslmb7bbgy46cv5idynx4frqscc23s";
   };
 
   prePatch = ''
