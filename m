From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/38] Update pkgs/stdenv/generic/setup.sh: group var declaration
Date: Tue, 22 Jun 2021 01:33:22 +0000
Message-ID: <127736.patch.dede942870e5@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/dede942870e5c4e99bdb8a3182290e23f7728943
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index f2cadbd9c4b1..a0c2266507a1 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -511,8 +511,7 @@ activatePackage() {
 }
 
 _activatePkgs() {
-    local hostOffset targetOffset
-    local pkg
+    local hostOffset targetOffset pkg
 
     for hostOffset in "${allPlatOffsets[@]}"; do
         local pkgsVar="${pkgAccumVarVars[$(( hostOffset + 1 ))]}"
