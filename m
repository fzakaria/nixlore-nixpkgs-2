From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-language-server: 3.19.2 -> 3.19.4
Date: Sun, 13 Dec 2026 08:44:01 +0000
Message-ID: <601747.patch.d97f5aeb396a@nixpkgs.nixlore.dev>
In-Reply-To: <601747@nixpkgs.nixlore.dev>
References: <601747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601747/commits/d97f5aeb396a11ed8ed0635871707281a3daed50
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lua-language-server: 3.19.3 -> 3.19.4
---
 pkgs/by-name/lu/lua-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index 8298087b0a9d..8dc11488e236 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lua-language-server";
-  version = "3.19.2";
+  version = "3.19.4";
 
   src = fetchFromGitHub {
     owner = "luals";
     repo = "lua-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-5faQvh+zyObOq25ExsDcp3XNZnczzHg+I2AnmQoT93c=";
+    hash = "sha256-HOIHbfEjkuEawmnlEp5QESU+ouo4epbhDEeNstVpr7g=";
     fetchSubmodules = true;
   };
 
