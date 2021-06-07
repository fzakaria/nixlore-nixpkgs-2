From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isync: 1.3.5 -> 1.3.6
Date: Mon, 07 Jun 2021 16:15:44 +0000
Message-ID: <126089.patch.079cf2cef408@nixpkgs.nixlore.dev>
In-Reply-To: <126089@nixpkgs.nixlore.dev>
References: <126089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126089/commits/079cf2cef4083adcc5f440bcd4a06b1fbbd6647a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2021-3578
---
 pkgs/tools/networking/isync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index 05605552cdc5..c88f497eaffc 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "isync";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/isync/${pname}-${version}.tar.gz";
-    sha256 = "0mbnrwac0p9na307r7qigzcaga69xcih74ixhwmv0d6lvkjk5xb8";
+    sha256 = "1vla4cc6viyfqhp54f29sy9i3fx7hmawmmnmw4f4bd2w4qqlgr8v";
   };
 
   nativeBuildInputs = [ pkg-config perl ];
