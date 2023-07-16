From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] spirv-tools: 2034.3.rc1 -> 1.3.257
Date: Sun, 16 Jul 2023 08:22:22 +0000
Message-ID: <243780.patch.ec16673b40c1@nixpkgs.nixlore.dev>
In-Reply-To: <243780@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780/commits/ec16673b40c19fb8fb3b34e064cc2dd6f382ab3b
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/spirv-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
index 63ff07b4ce54..f2d4cccba854 100644
--- a/pkgs/development/tools/spirv-tools/default.nix
+++ b/pkgs/development/tools/spirv-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "2023.3.rc1";
+  version = "1.3.257";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "v${version}";
-    hash = "sha256-HV7jNvgTRRGnhurtT5pf5f5gzUOmr3iWNcDc8TE4ICQ=";
+    rev = "tmp-${version}";
+    hash = "sha256-TNyPYV/OISlWtVtQ/ZGlcztw7UkU3bz6VetzEUtBimo=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
