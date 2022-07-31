From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/ghdl/default.nix
Date: Sun, 31 Jul 2022 22:02:11 +0000
Message-ID: <184352.patch.39c2c983a425@nixpkgs.nixlore.dev>
In-Reply-To: <184352@nixpkgs.nixlore.dev>
References: <184352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184352/commits/39c2c983a425fbb05d3442cb8c740552c2208969
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/ghdl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
index 967c069ec46c..51ebab685630 100644
--- a/pkgs/development/compilers/ghdl/default.nix
+++ b/pkgs/development/compilers/ghdl/default.nix
@@ -3,7 +3,6 @@
 
 assert backend == "mcode" || backend == "llvm";
 
-let gnat = gnat11; in  # ghdl-1.0.0 does not build with gnat12
 stdenv.mkDerivation rec {
   pname = "ghdl-${backend}";
   version = "1.0.0";
