From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <user8715@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/games/itch/default.nix
Date: Tue, 19 Jan 2021 20:26:40 +0000
Message-ID: <110012.patch.378040b45b37@nixpkgs.nixlore.dev>
In-Reply-To: <110012@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012/commits/378040b45b37f911fa9ef5a7ccfbeff8bcdaa903
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/itch/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
index f49bd9684a6e..22d83f498e55 100644
--- a/pkgs/games/itch/default.nix
+++ b/pkgs/games/itch/default.nix
@@ -9,9 +9,8 @@
 }:
 
 stdenv.mkDerivation rec {
-
-  version = "v1.24.0";
-  name = "itch-setup-${version}";
+  pname = "itch-setup";
+  version = "1.24.0";
 
   src = fetchurl {
     url = "https://github.com/itchio/itch-setup/archive/${version}.tar.gz";
