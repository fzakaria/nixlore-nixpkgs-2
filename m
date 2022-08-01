From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/vk-bootstrap/default.nix
Date: Mon, 01 Aug 2022 16:46:08 +0000
Message-ID: <184600.patch.20c0b77e25c7@nixpkgs.nixlore.dev>
In-Reply-To: <184600@nixpkgs.nixlore.dev>
References: <184600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184600/commits/20c0b77e25c7649edcb11566d613a21602fa88b3
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/development/libraries/vk-bootstrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/vk-bootstrap/default.nix b/pkgs/development/libraries/vk-bootstrap/default.nix
index d5e3fe5ac578..d45848a46904 100644
--- a/pkgs/development/libraries/vk-bootstrap/default.nix
+++ b/pkgs/development/libraries/vk-bootstrap/default.nix
@@ -10,6 +10,7 @@
 stdenv.mkDerivation rec {
   pname = "vk-bootstrap";
   version = "0.5";
+  outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "charles-lunarg";
