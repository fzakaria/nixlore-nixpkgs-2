From: "drsk" <drsk@lavabit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: added dev libraries for the emulator
Date: Sun, 31 Jan 2021 20:12:40 +0000
Message-ID: <111492.patch.e61901844961@nixpkgs.nixlore.dev>
In-Reply-To: <111492@nixpkgs.nixlore.dev>
References: <111492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111492/commits/e619018449617fec0e8b0f6e2be7cc300420e74e
X-GitHub-Login: drsk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Four additional libraries seem to be needed to start the emulator on my
machine.
---
 pkgs/development/compilers/flutter/flutter.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 8cac4a18fbea..4a7aa0d01463 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -25,6 +25,10 @@
 , libXcursor
 , libXdamage
 , libXfixes
+, libXrender
+, libXtst
+, libXi
+, libXext
 , libGL
 , nspr
 , nss
@@ -114,7 +118,11 @@ let
         libXcomposite
         libXcursor
         libXdamage
+        libXext
         libXfixes
+        libXi
+        libXrender
+        libXtst
         libGL
         nspr
         nss
