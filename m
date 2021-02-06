From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 1.10.45 -> 6.3.3
Date: Sat, 06 Feb 2021 20:27:06 +0000
Message-ID: <112200.patch.406227757f54@nixpkgs.nixlore.dev>
In-Reply-To: <112200@nixpkgs.nixlore.dev>
References: <112200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112200/commits/406227757f54635454de7fc3d6bd35f90698bc34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/super-productivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/super-productivity/default.nix b/pkgs/applications/networking/super-productivity/default.nix
index 38d12710cca1..3316f99c3f88 100644
--- a/pkgs/applications/networking/super-productivity/default.nix
+++ b/pkgs/applications/networking/super-productivity/default.nix
@@ -5,7 +5,7 @@
 
 let
 
-  version = "1.10.45";
+  version = "6.3.3";
 
   rpath = lib.makeLibraryPath [
     alsaLib
@@ -47,7 +47,7 @@ let
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity_${version}_amd64.deb";
-        sha256 = "0jfi0lfijnhij9jvkhxgyvq8m1jzaym8n1c7707fv3hjh1h0vxn1";
+        sha256 = "sha256-qF+nUWJf8MpFT81Paw2tej3aJXXkvOnaSnWGx8j3Qzc=";
       }
     else
       throw "super-productivity is not supported on ${stdenv.hostPlatform.system}";
