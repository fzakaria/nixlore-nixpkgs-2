From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2,gtk3: rename derivation name
Date: Sun, 30 Jul 2023 20:21:27 +0000
Message-ID: <246248.patch.52e979f9e637@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248/commits/52e979f9e63793ee9f4e1d3dc3c2ad02a83de885
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/2.x.nix | 2 +-
 pkgs/development/libraries/gtk/3.x.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 539cfc37051b..015d998b3d76 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -37,7 +37,7 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk+";
+  pname = "gtk2";
   version = "2.24.33";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index a527faf5a8be..dc664a961c46 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -62,7 +62,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk+3";
+  pname = "gtk3";
   version = "3.24.38";
 
   outputs = [ "out" "dev" ] ++ lib.optional withIntrospection "devdoc";
