From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] translatelocally: unstable-2023-08-25 -> unstable-2023-09-14
Date: Mon, 11 Sep 2023 16:19:26 +0000
Message-ID: <254580.patch.3beb28633d22@nixpkgs.nixlore.dev>
In-Reply-To: <254580@nixpkgs.nixlore.dev>
References: <254580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254580/commits/3beb28633d22b57f333c97c22d79571870c82ed2
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/translatelocally/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/translatelocally/default.nix b/pkgs/applications/misc/translatelocally/default.nix
index 81aa9ec91bcf..2a1eac0deaa6 100644
--- a/pkgs/applications/misc/translatelocally/default.nix
+++ b/pkgs/applications/misc/translatelocally/default.nix
@@ -3,17 +3,17 @@
 }:
 
 let
-  rev = "f8a2dba0a63989c6b3a7be36f736ed478cad1dd2";
+  rev = "cda79ea026b40ad2b633f16493cdcf12d5220959";
 
 in stdenv.mkDerivation (finalAttrs: {
   pname = "translatelocally";
-  version = "unstable-2023-08-25";
+  version = "unstable-2023-09-14";
 
   src = fetchFromGitHub {
     owner = "XapaJIaMnu";
     repo = "translateLocally";
     inherit rev;
-    hash = "sha256-uUdDi0CwCR/FQjw5D2s088d/Tp7NQOI0ia30oOhlGoc=";
+    hash = "sha256-EHTPoXDYCSDNPWKzEarOYHGdOSiSnWqpa0kyT6jkNSI=";
     fetchSubmodules = true;
   };
 
