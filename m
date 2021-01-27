From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Apply suggestions from code review
Date: Wed, 27 Jan 2021 21:35:53 +0000
Message-ID: <110962.patch.a53cddfeee18@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/a53cddfeee182dffa61f5b2a8c9567b867344cba
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index 2d868f1faaa2..422e315fc9a6 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -1,7 +1,8 @@
 { stdenv, lib, fetchFromGitHub, installShellFiles }:
+
 stdenv.mkDerivation rec {
-  version = "6.10.1";
   pname = "nb";
+  version = "6.10.1";
 
   src = fetchFromGitHub {
     owner = "xwmx";
@@ -17,7 +18,6 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin/
     mv nb $out/bin/
-    
     runHook postInstall
   '';
 
