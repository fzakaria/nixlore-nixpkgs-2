From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dab_lib: unstable-2021-12-28 -> unstable-2023-03-25
Date: Sat, 25 Mar 2023 20:00:46 +0000
Message-ID: <223124.patch.793bd718629e@nixpkgs.nixlore.dev>
In-Reply-To: <223124@nixpkgs.nixlore.dev>
References: <223124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223124/commits/793bd718629e5974bb2e85558bb9186a1340af0e
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dab_lib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
index 019456b3c5d7..2838309d5e5c 100644
--- a/pkgs/development/libraries/dab_lib/default.nix
+++ b/pkgs/development/libraries/dab_lib/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation {
   pname = "dab_lib";
-  version = "unstable-2021-12-28";
+  version = "unstable-2023-03-25";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";
     repo = "dab-cmdline";
-    rev = "d23adb3616bb11d98a909aceecb5a3b9507a674c";
-    sha256 = "sha256-n/mgsldgXEOLHZEL1cmsqXgFXByWoMeNXNoDWqPpipA=";
+    rev = "d615e2ba085f91dc7764cc28dfc4c9df49ee1a93";
+    hash = "sha256-KSkOg0a5iq+13kClQqj+TaEP/PsLUrm8bMmiJEAZ+C4=";
   };
 
   sourceRoot = "source/library/";
