From: "yqrashawn" <namy.19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goku: 0.3.6 -> 0.5.1
Date: Sat, 16 Apr 2022 02:58:57 +0000
Message-ID: <168863.patch.f77b63b46f44@nixpkgs.nixlore.dev>
In-Reply-To: <168863@nixpkgs.nixlore.dev>
References: <168863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168863/commits/f77b63b46f44a29625b91b0d0a15b8e8d878a350
X-GitHub-Login: yqrashawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index c729ee6010c5..af392e535da9 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "goku";
-  version = "0.3.6";
+  version = "0.5.1";
 
   src = fetchurl {
     url = "https://github.com/yqrashawn/GokuRakuJoudo/releases/download/v${version}/goku.tar.gz";
-    sha256 = "1pss1k2slbqzpfynik50pdk4jsaiag4abhmr6kadmaaj18mfz7ai";
+    sha256 = "7c9304a5b4265575ca154bc0ebc04fcf812d14981775966092946cf82f65c782";
   };
 
   sourceRoot = ".";
