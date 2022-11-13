From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/78] flutter: Remove stray dollar sign from name string
Date: Sun, 13 Nov 2022 13:25:48 +0000
Message-ID: <201027.patch.4df7d07ab1d8@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/4df7d07ab1d829c16e4aa36a012b161825b717d9
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index af2cda1b712a..7500f057078e 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -25,7 +25,7 @@ let
 
   self =
     stdenv.mkDerivation {
-      name = "$flutter-${version}-unwrapped";
+      name = "flutter-${version}-unwrapped";
       inherit src patches version;
 
       outputs = [ "out" "cache" ];
