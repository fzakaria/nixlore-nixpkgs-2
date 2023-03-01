From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove unused patch block
Date: Wed, 01 Mar 2023 22:46:44 +0000
Message-ID: <219070.patch.cbcda2422953@nixpkgs.nixlore.dev>
In-Reply-To: <219070@nixpkgs.nixlore.dev>
References: <219070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219070/commits/cbcda2422953ee3a06e8cd707d1fbf1edc49ad93
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vokoscreen-ng/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
index ebc3e6f6096f..2f9bc2c7badd 100644
--- a/pkgs/applications/video/vokoscreen-ng/default.nix
+++ b/pkgs/applications/video/vokoscreen-ng/default.nix
@@ -30,12 +30,6 @@ mkDerivation rec {
     sha256 = "sha256-4VEIQj9/rSzXM5EQFt2I+cKKOM1URKlblf+6vlWEuO0=";
   };
 
-  patches = [
-    # Adaptation of previously used https://github.com/City-busz/vokoscreenNG/commit/0a3784095ecca582f7eb09551ceb34c309d83637 patch
-    # used for 3.0.5 but incompatible at least since 3.0.8. The issue is addressed here https://github.com/vkohaupt/vokoscreenNG/issues/139
-    /* ./linux-support-installation-target.patch */
-  ];
-
   qmakeFlags = [ "src/vokoscreenNG.pro" ];
 
   nativeBuildInputs = [ qttools pkg-config qmake wrapQtAppsHook ];
