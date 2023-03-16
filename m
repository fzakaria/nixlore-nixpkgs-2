From: "Julian Arni" <jkarni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
Date: Thu, 16 Mar 2023 15:19:44 +0000
Message-ID: <221500.patch.d19851b23ff8@nixpkgs.nixlore.dev>
In-Reply-To: <221500@nixpkgs.nixlore.dev>
References: <221500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221500/commits/d19851b23ff89e22de181a9178ed20c20304c0e9
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
index b9b84902fe2f..bad61f02ad94 100644
--- a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
+++ b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
@@ -30,8 +30,7 @@ stdenv.mkDerivation {
       include \
       $out/
 
-    mkdir -p $out/share/doc
-    install -D ../LICENSE $out/share/doc
+    install -m 0644 -D ../LICENSE $out/share/doc/LICENSE
 
     runHook postInstall
   '';
