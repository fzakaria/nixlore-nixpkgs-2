From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esptool: 3.3.1 -> 4.3
Date: Fri, 27 May 2022 10:45:57 +0000
Message-ID: <174903.patch.42536cb020af@nixpkgs.nixlore.dev>
In-Reply-To: <174903@nixpkgs.nixlore.dev>
References: <174903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174903/commits/42536cb020af2777527211ae78bd0dcad8dc5e32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/esptool/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/esptool/default.nix b/pkgs/tools/misc/esptool/default.nix
index e48e02694052..fa6997bce319 100644
--- a/pkgs/tools/misc/esptool/default.nix
+++ b/pkgs/tools/misc/esptool/default.nix
@@ -2,13 +2,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "esptool";
-  version = "3.3.1";
+  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esptool";
-    rev = "v${version}";
-    hash = "sha256-9WmiLji7Zoad5WIzgkpvkI9t96sfdkCtFh6zqVxF7qo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-mzBwBecOotcxZ1xtAewzP8UUjYCkbuX3rx3HHOs9hLM=";
   };
 
   postPatch = ''
