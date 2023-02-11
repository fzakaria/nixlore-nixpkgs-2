From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix yubioath for flutter 3.7.3
Date: Sat, 11 Feb 2023 00:49:42 +0000
Message-ID: <215754.patch.5deb99bdccbb@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754/commits/5deb99bdccbbb97e7562dee4ba8a3ee3021688e6
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
index dde9f3b69862..f1ef9521165b 100644
--- a/pkgs/applications/misc/yubioath-flutter/default.nix
+++ b/pkgs/applications/misc/yubioath-flutter/default.nix
@@ -10,8 +10,8 @@
 }:
 let
   vendorHashes = {
-    x86_64-linux = "sha256-Upe0cEDG02RJD50Ht9VNMwkelsJHX8zOuJZssAhMuMY=";
-    aarch64-linux = "sha256-lKER4+gcyFqnCvgBl/qdVBCbUpocWUnXGLXsX82MSy4=";
+    x86_64-linux = "sha256-eTpbccqcCliejc0SHzj7YS8D2+WZmcmSJVPhV46IX+U=";
+    aarch64-linux = "sha256-76NiHYAUu25dMsyCgj8hIq6Kd+uHT3PHZLiCraHpMSE=";
   };
 in
 flutter.mkFlutterApp rec {
