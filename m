From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cln: 1.3.7 -> 1.3.8
Date: Mon, 14 Dec 2026 01:28:52 +0000
Message-ID: <602150.patch.0aec74cf17fd@nixpkgs.nixlore.dev>
In-Reply-To: <602150@nixpkgs.nixlore.dev>
References: <602150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602150/commits/0aec74cf17fd85292b050467ef055b6e613987d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cln/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cln/package.nix b/pkgs/by-name/cl/cln/package.nix
index 0cf74f6ee4f4..c7c25fc785e2 100644
--- a/pkgs/by-name/cl/cln/package.nix
+++ b/pkgs/by-name/cl/cln/package.nix
@@ -7,11 +7,11 @@
 
 gccStdenv.mkDerivation rec {
   pname = "cln";
-  version = "1.3.7";
+  version = "1.3.8";
 
   src = fetchurl {
     url = "${meta.homepage}cln-${version}.tar.bz2";
-    sha256 = "sha256-fH7YR0lYM35N9btX6lF2rQNlAEy7mLYhdlvEYGoQ2Gs=";
+    sha256 = "sha256-tXq/AZPmN7ZRvCNyowT9EkFOu2NXr95sPEs4gS6I4I8=";
   };
 
   buildInputs = [ gmp ];
