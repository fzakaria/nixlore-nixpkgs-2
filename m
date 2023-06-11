From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 24.1.1 -> 24.1.2
Date: Sun, 11 Jun 2023 21:49:36 +0000
Message-ID: <237255.patch.d6d18b9f3ea8@nixpkgs.nixlore.dev>
In-Reply-To: <237255@nixpkgs.nixlore.dev>
References: <237255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237255/commits/d6d18b9f3ea899d4196dda1994348dfa3e10127b
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/be5invis/iosevka/compare/v24.1.1...v24.1.2
---
 pkgs/data/fonts/iosevka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 0c24c1e5c30e..d9ee89ef4179 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -55,16 +55,16 @@ assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
   pname = if set != null then "iosevka-${set}" else "iosevka";
-  version = "24.1.1";
+  version = "24.1.2";
 
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "iosevka";
     rev = "v${version}";
-    hash = "sha256-kzf/DFks/Ovhl6uMw5Bqhq+j+alrUd4E49jgSmp2E2k=";
+    hash = "sha256-gd4IfS7Oo0LDiaQooWmK3bmR3bdMcZ0JdCW1S69/rko=";
   };
 
-  npmDepsHash = "sha256-FKA3D05E5A0Z3wdCYLzoTyYKLay25sc3O61rOzkIN2E=";
+  npmDepsHash = "sha256-FBtx3yvOlYJVEoqEG7jhOzv2Dl6OVe/2c2WA7dJbybQ=";
 
   nativeBuildInputs = [
     remarshal
