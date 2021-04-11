From: "jgart" <47760695+jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez-matchable: typo fix in the description value
Date: Sun, 11 Apr 2021 20:53:17 +0000
Message-ID: <119188.patch.5254f185d3a6@nixpkgs.nixlore.dev>
In-Reply-To: <119188@nixpkgs.nixlore.dev>
References: <119188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119188/commits/5254f185d3a6389898afa97fd2577368082b5a27
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the typo "protable" and changes it to "portable" in the meta-attribute.

I found this typo while browsing around through search.nixos.org
---
 pkgs/development/chez-modules/chez-matchable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/chez-modules/chez-matchable/default.nix b/pkgs/development/chez-modules/chez-matchable/default.nix
index d3f4e3fbe636..2bbf244d8fe3 100644
--- a/pkgs/development/chez-modules/chez-matchable/default.nix
+++ b/pkgs/development/chez-modules/chez-matchable/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   doCheck = false;
 
   meta = {
-    description = "This is a Library for ChezScheme providing the protable hygenic pattern matcher by Alex Shinn";
+    description = "This is a Library for ChezScheme providing the portable hygenic pattern matcher by Alex Shinn";
     homepage = "https://github.com/fedeinthemix/chez-matchable/";
     maintainers = [ stdenv.lib.maintainers.jitwit ];
     license = stdenv.lib.licenses.publicDomain;
