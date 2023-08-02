From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vgm2x: 0.0.0-unstable-2023-05-10 -> 0.0.0-unstable-2023-08-27
Date: Wed, 02 Aug 2023 11:44:01 +0000
Message-ID: <246771.patch.08038ebd5450@nixpkgs.nixlore.dev>
In-Reply-To: <246771@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771/commits/08038ebd545060a813554d70e1b893412d80cf89
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgm2x/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index 8df1bf12f8d8..ff2fa28e7be7 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgm2x";
-  version = "0.0.0-unstable-2023-05-10";
+  version = "0.0.0-unstable-2023-08-27";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "vgm2x";
-    rev = "c46c63c84d79aaa274f5259b5d7967181282cc0b";
-    hash = "sha256-Y5O82Y1882Dokz6tuEPqbkKvzoZbUiJlj6lFK9GCUuY=";
+    rev = "5128055ab2b356e173b53e2afd31202a59505a39";
+    hash = "sha256-DwDcSUdfOsDlajYtzg5xM5P9QPOqLp8b0sEpE18kfzA=";
   };
 
   postPatch = ''
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "VGM file extraction tools";
     homepage = "https://github.com/vampirefrog/vgm2x";
     license = licenses.gpl3Only;
+    mainProgram = "vgm2opm";
     maintainers = with maintainers; [ OPNA2608 ];
     platforms = platforms.all;
   };
