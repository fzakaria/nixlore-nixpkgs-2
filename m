From: "Ivan Tham" <pickfire@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk3: 3.24.21 -> 3.24.23
Date: Thu, 15 Oct 2020 17:24:46 +0000
Message-ID: <100621.patch.0908e816dd7b@nixpkgs.nixlore.dev>
In-Reply-To: <100621@nixpkgs.nixlore.dev>
References: <100621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100621/commits/0908e816dd7bd3ff988342486baa4cbe8c195f3c
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index bf78d15d39c6..d49f2f3c96d7 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -48,7 +48,7 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "gtk+3";
-  version = "3.24.21";
+  version = "3.24.23";
 
   outputs = [ "out" "dev" ] ++ optional withGtkDoc "devdoc";
   outputBin = "dev";
