From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: unstable-2023-05-04 -> unstable-2023-06-29
Date: Sat, 01 Jul 2023 05:45:02 +0000
Message-ID: <240852.patch.61925cc7737f@nixpkgs.nixlore.dev>
In-Reply-To: <240852@nixpkgs.nixlore.dev>
References: <240852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240852/commits/61925cc7737f1805c1fa3d6ae83bb630881e7a2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/vgmtools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/vgmtools/default.nix b/pkgs/tools/audio/vgmtools/default.nix
index 2300609beea1..857bf7c503f3 100644
--- a/pkgs/tools/audio/vgmtools/default.nix
+++ b/pkgs/tools/audio/vgmtools/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vgmtools";
-  version = "unstable-2023-05-04";
+  version = "unstable-2023-06-29";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "0a7814304b9664ff1cf167e209ff354d222773a4";
-    hash = "sha256-YEOuT5RN0zFT7rU4KfxYS0Ec+rUL3Flsgx9IrELnhGg=";
+    rev = "e1f3e053e390bde6bd53b81bd853a0298ccb0ab4";
+    hash = "sha256-evIvW9Nk9g7R+EmaQXLmr0ecpAS5Ashditk3komBwyw=";
   };
 
   nativeBuildInputs = [
