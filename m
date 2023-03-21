From: =?utf-8?q?Vilhelm_Bergs=C3=B8e?= <vilhelmbergsoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectrwm: SPECTRWM_3_4_1 -> 06e3733
Date: Tue, 21 Mar 2023 22:37:43 +0000
Message-ID: <222433.patch.c48c7283f463@nixpkgs.nixlore.dev>
In-Reply-To: <222433@nixpkgs.nixlore.dev>
References: <222433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222433/commits/c48c7283f4639ad09ae08ab39afc7976990f01c8
X-GitHub-Login: vilhelmbergsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump spectrwm to 06e3733
---
 pkgs/applications/window-managers/spectrwm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/spectrwm/default.nix b/pkgs/applications/window-managers/spectrwm/default.nix
index 11ef2979afe0..7c4a1faddb31 100644
--- a/pkgs/applications/window-managers/spectrwm/default.nix
+++ b/pkgs/applications/window-managers/spectrwm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "spectrwm";
-  version = "3.4.1";
+  version = "unstable-2023-05-07";
 
   src = fetchFromGitHub {
     owner = "conformal";
     repo = "spectrwm";
-    rev = "SPECTRWM_3_4_1";
-    sha256 = "0bf0d25yr0craksamczn2mdy6cjp27l88smihlw9bw4p6a2qhi41";
+    rev = "06e3733175969c307a6fd47240a7a37b29d60513";
+    sha256 = "QcEwFg9QTi+cCl2JghKOzEZ19LP/ZFMbZJAMJ0BLH9M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
