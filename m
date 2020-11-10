From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update pkgs/tools/misc/Archi/default.nix
Date: Tue, 10 Nov 2020 22:28:55 +0000
Message-ID: <103355.patch.928e983e0a61@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/928e983e0a615ef39d708da45056ea9be5f279cf
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/Archi/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/Archi/default.nix b/pkgs/tools/misc/Archi/default.nix
index 4d42f17415d8..81b171ea83d2 100644
--- a/pkgs/tools/misc/Archi/default.nix
+++ b/pkgs/tools/misc/Archi/default.nix
@@ -1,10 +1,9 @@
 { stdenv, fetchurl }:
 
-let version = "4.7.1";
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
 
   pname = "Archi";
-  inherit version;
+  version = "4.7.1";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
