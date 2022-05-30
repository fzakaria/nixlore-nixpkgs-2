From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] mitscheme: mark broken for x86_64
Date: Mon, 30 May 2022 20:41:38 +0000
Message-ID: <175520.patch.fbe4d536aa01@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/fbe4d536aa0175945104017da42ae374adc5ed0c
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mit-scheme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
index 75b3d1128e45..631a96a52559 100644
--- a/pkgs/development/compilers/mit-scheme/default.nix
+++ b/pkgs/development/compilers/mit-scheme/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation {
   doCheck = false;
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "MIT/GNU Scheme, a native code Scheme compiler";
 
     longDescription =
