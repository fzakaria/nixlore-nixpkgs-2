From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: 3.60.14 -> 3.64.16
Date: Tue, 02 Nov 2021 13:34:02 +0000
Message-ID: <144243.patch.436b0623681f@nixpkgs.nixlore.dev>
In-Reply-To: <144243@nixpkgs.nixlore.dev>
References: <144243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144243/commits/436b0623681fecc54e7e2be8c4af2cb225593ba9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/grapejuice/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 35a55ba307ed..4c360b2040ad 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -15,13 +15,13 @@
 
 python3Packages.buildPythonApplication rec  {
   pname = "grapejuice";
-  version = "3.60.14";
+  version = "3.64.16";
 
   src = fetchFromGitLab {
     owner = "BrinkerVII";
     repo = "grapejuice";
-    rev = "8a86aa31444f6afa97e4ab4cc2c651b1243b8349";
-    sha256 = "sha256-2+zG0O5ZW3rA4c83HXWsQ/V72KwHgrynDH0i3rLBWwU=";
+    rev = "a5bc65e094bbfb86e6142ac1da59017ddccff69e";
+    sha256 = "sha256-3+5LWn+UBgLAX683MPHRHQMpW+gC5hGIwTtRVJHRWeE=";
   };
 
   nativeBuildInputs = [
