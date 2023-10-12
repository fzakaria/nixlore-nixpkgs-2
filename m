From: "Declan Rixon" <declan.fraser.rixon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glslls: 0.4.1 -> 0.5.0
Date: Thu, 12 Oct 2023 10:55:13 +0000
Message-ID: <260661.patch.3369ea2e3dbe@nixpkgs.nixlore.dev>
In-Reply-To: <260661@nixpkgs.nixlore.dev>
References: <260661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260661/commits/3369ea2e3dbe0354c840a6a9025d6cbcecad3e95
X-GitHub-Login: MadelineBaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49af60fb77d581032ee26922697ced196e30d564)
---
 pkgs/development/tools/language-servers/glslls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/glslls/default.nix b/pkgs/development/tools/language-servers/glslls/default.nix
index 59b3e2ad38ee..093f6c583b16 100644
--- a/pkgs/development/tools/language-servers/glslls/default.nix
+++ b/pkgs/development/tools/language-servers/glslls/default.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glslls";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "svenstaro";
     repo = "glsl-language-server";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-UgQXxme0uySKYhhVMOO7+EZ4BL2s8nmq9QxC2SFQqRg=";
+    hash = "sha256-wi1QiqaWRh1DmIhwmu94lL/4uuMv6DnB+whM61Jg1Zs=";
   };
 
   nativeBuildInputs = [
