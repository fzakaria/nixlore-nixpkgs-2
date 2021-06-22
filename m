From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/38] Update pkgs/stdenv/generic/setup.sh: group var declaration
Date: Tue, 22 Jun 2021 01:33:23 +0000
Message-ID: <127736.patch.5b3a4f156203@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/5b3a4f1562033f29fcbe12dc405b77a475cab650
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index a0c2266507a1..b4b2f8ec41b5 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -538,8 +538,7 @@ _activatePkgs
 # with this information to the relevant env hook array, but bash
 # doesn't have closures, so it's easier to just pass this in.
 _addToEnv() {
-    local depHostOffset depTargetOffset
-    local pkg
+    local depHostOffset depTargetOffset pkg
 
     for depHostOffset in "${allPlatOffsets[@]}"; do
         local hookVar="${pkgHookVarVars[$(( depHostOffset + 1 ))]}"
