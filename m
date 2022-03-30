From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] disnixos: 0.9.2 -> 0.9.3
Date: Wed, 30 Mar 2022 02:22:27 +0000
Message-ID: <166351.patch.bcdca2c55d5f@nixpkgs.nixlore.dev>
In-Reply-To: <166351@nixpkgs.nixlore.dev>
References: <166351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166351/commits/bcdca2c55d5faf3f1aa9f2d0c0918c848b19a629
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 216e5571b102ca49f0cf214f5dc2ed3c2ac13ab6)
---
 pkgs/tools/package-management/disnix/disnixos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/disnix/disnixos/default.nix b/pkgs/tools/package-management/disnix/disnixos/default.nix
index 35541fa36ac5..05a9e45c9562 100644
--- a/pkgs/tools/package-management/disnix/disnixos/default.nix
+++ b/pkgs/tools/package-management/disnix/disnixos/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "disnixos";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchurl {
     url = "https://github.com/svanderburg/disnixos/releases/download/${pname}-${version}/${pname}-${version}.tar.gz";
-    sha256 = "0zcghb9nm911bfwpzcgj4ga2cndxbzp5pmrxff711qydrwgy7sg7";
+    sha256 = "0nm7g184xh6xzjz4a40a7kgfnpmq043x6v0cynpffa6wd9jv89s9";
   };
 
   nativeBuildInputs = [ pkg-config ];
