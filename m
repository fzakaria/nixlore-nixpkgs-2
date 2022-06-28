From: "Matthew Kenigsberg" <40775676+mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typo
Date: Tue, 28 Jun 2022 20:03:24 +0000
Message-ID: <179481.patch.d51d2f549872@nixpkgs.nixlore.dev>
In-Reply-To: <179481@nixpkgs.nixlore.dev>
References: <179481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179481/commits/d51d2f54987269251347c03ec0190ff0b9a311fc
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute-all.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 57b160bbe901..f49d56041f7e 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -2,7 +2,7 @@
 
 args:
 
-# see the substituteAll in the nixpkgs documentation for usage and constaints
+# see the substituteAll in the nixpkgs documentation for usage and constraints
 stdenvNoCC.mkDerivation ({
   name = if args ? name then args.name else baseNameOf (toString args.src);
   builder = ./substitute-all.sh;
