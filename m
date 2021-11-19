From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] isl_0_24: fix sha256
Date: Fri, 19 Nov 2021 22:47:31 +0000
Message-ID: <146693.patch.b863bce27632@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/b863bce276323e74c59d12bc1e2c9f0224ee6ee7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.24.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/isl/0.24.0.nix b/pkgs/development/libraries/isl/0.24.0.nix
index 3fbc9c7b3acf..90eb5ec0fac2 100644
--- a/pkgs/development/libraries/isl/0.24.0.nix
+++ b/pkgs/development/libraries/isl/0.24.0.nix
@@ -4,7 +4,7 @@ import ./generic.nix rec {
     "mirror://sourceforge/libisl/isl-${version}.tar.xz"
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
-  sha256 = "1ak1gq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
+  sha256 = "1bgbk6n93qqn7w8v21kxf4x6dc3z0ypqrzvgfd46nhagak60ac84";
   configureFlags = [
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
   ];
