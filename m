From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove redundant import
Date: Sat, 16 Jul 2022 22:30:00 +0000
Message-ID: <181772.patch.e78b32da1718@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772/commits/e78b32da17187034e4dad104b1b222500fa6ed59
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.7-bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/1.7-bin.nix b/pkgs/development/compilers/julia/1.7-bin.nix
index b1f0d45c1dc8..e4a4861f8c7a 100644
--- a/pkgs/development/compilers/julia/1.7-bin.nix
+++ b/pkgs/development/compilers/julia/1.7-bin.nix
@@ -1,4 +1,4 @@
-{ autoPatchelfHook, fetchurl, lib, stdenv, fixDarwinDylibNames }:
+{ autoPatchelfHook, fetchurl, lib, stdenv }:
 
 stdenv.mkDerivation rec {
   pname = "julia-bin";
