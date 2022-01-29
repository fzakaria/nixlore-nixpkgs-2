From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sile: 0.12.1 -> 0.12.2
Date: Sat, 29 Jan 2022 10:06:58 +0000
Message-ID: <157260.patch.5ccd549e68d3@nixpkgs.nixlore.dev>
In-Reply-To: <157260@nixpkgs.nixlore.dev>
References: <157260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157260/commits/5ccd549e68d3405b9c8f284e0755fcd5496f37b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/sile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 9e9e818bb530..b151ec05c3ed 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -38,11 +38,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sile";
-  version = "0.12.1";
+  version = "0.12.2";
 
   src = fetchurl {
     url = "https://github.com/sile-typesetter/sile/releases/download/v${version}/${pname}-${version}.tar.xz";
-    sha256 = "1dw8qs5y2m90vhjsxpnvnr8blq0ld2fvny5ir8zjharja7wny24i";
+    sha256 = "sha256-UQNn8PVfN3DVMCGfjspgLQtrmr+C3oNJLLDIXB9ZlkY=";
   };
 
   configureFlags = [
