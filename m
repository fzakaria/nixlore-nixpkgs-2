From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yubioath-flutter: fix hashes for flutter 3.7.9
Date: Fri, 31 Mar 2023 15:58:12 +0000
Message-ID: <224090.patch.680c23171297@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090/commits/680c2317129705c6e6b6e22b44371ed5103d57b8
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
index dde9f3b69862..969885d20050 100644
--- a/pkgs/applications/misc/yubioath-flutter/default.nix
+++ b/pkgs/applications/misc/yubioath-flutter/default.nix
@@ -10,8 +10,8 @@
 }:
 let
   vendorHashes = {
-    x86_64-linux = "sha256-Upe0cEDG02RJD50Ht9VNMwkelsJHX8zOuJZssAhMuMY=";
-    aarch64-linux = "sha256-lKER4+gcyFqnCvgBl/qdVBCbUpocWUnXGLXsX82MSy4=";
+    x86_64-linux = "sha256-XPXyTf5NBe3DovRle+l3Fr6Y7wBOUmFZy0GpgNCtR1w=";
+    aarch64-linux = "sha256-gReSoBt+mjtQHLEBdWwJuYClv1wG3NLRIpJZa3Mcixo=";
   };
 in
 flutter.mkFlutterApp rec {
