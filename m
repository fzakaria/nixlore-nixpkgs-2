From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halftone: 0.2.1 -> 0.3.0
Date: Sat, 10 Jun 2023 00:46:59 +0000
Message-ID: <236953.patch.2ab7adb090a4@nixpkgs.nixlore.dev>
In-Reply-To: <236953@nixpkgs.nixlore.dev>
References: <236953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236953/commits/2ab7adb090a485697db58bfbabc7e87738bedcbe
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/halftone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/halftone/default.nix b/pkgs/applications/graphics/halftone/default.nix
index a2106049ef04..b2d3c5ccec14 100644
--- a/pkgs/applications/graphics/halftone/default.nix
+++ b/pkgs/applications/graphics/halftone/default.nix
@@ -15,13 +15,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "halftone";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "tfuxu";
     repo = pname;
     rev = version;
-    hash = "sha256-EYxnGpVKPV3Xg6dH3m1aC3/pDigUxkNF7C8U16n8al8=";
+    hash = "sha256-C/AzaKXZx/0mbrG5v2I5kKcw3N0gh/m/9zshbZfzECw=";
   };
 
   format = "other";
