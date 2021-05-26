From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hobbes: use pname rather than name
Date: Wed, 26 May 2021 13:08:12 +0000
Message-ID: <124490.patch.2052f773fa7c@nixpkgs.nixlore.dev>
In-Reply-To: <124490@nixpkgs.nixlore.dev>
References: <124490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124490/commits/2052f773fa7c5483330a796749660e1308717a9f
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hobbes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
index 79a740a9ce4a..1dd28af3bf4c 100644
--- a/pkgs/development/tools/hobbes/default.nix
+++ b/pkgs/development/tools/hobbes/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cmake, llvm_12, ncurses, readline, zlib, libxml2 }:
 
 stdenv.mkDerivation {
-  name = "hobbes";
+  pname = "hobbes";
   version = "unstable-2021-04-28";
 
   src = fetchFromGitHub {
