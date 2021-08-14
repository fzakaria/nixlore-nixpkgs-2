From: "NetForceExplorer" <fischbach.tobias-michael@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/tools/graphics/grace/default.nix
Date: Sat, 14 Aug 2021 19:06:26 +0000
Message-ID: <134067.patch.2ce9682a6096@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/2ce9682a60963877659e1203a583603c6b2e98f1
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/tools/graphics/grace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
index 17efb2e3751d..781684d574fb 100644
--- a/pkgs/tools/graphics/grace/default.nix
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -16,7 +16,7 @@
 , libXt
 }:
 
-gccStdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
     pname = "grace";
     version = "5.1.25";
     src = fetchurl {
