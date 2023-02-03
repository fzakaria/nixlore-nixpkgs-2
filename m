From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iosevka: remove superfluous inputs
Date: Fri, 03 Feb 2023 10:08:51 +0000
Message-ID: <214344.patch.6dd324df0dd0@nixpkgs.nixlore.dev>
In-Reply-To: <214344@nixpkgs.nixlore.dev>
References: <214344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214344/commits/6dd324df0dd0da79fd58a4ae6f9ec2605e5745df
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index f64364eaab41..f9609c6c485b 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -1,9 +1,7 @@
 { stdenv
 , lib
-, pkgs
 , buildNpmPackage
 , fetchFromGitHub
-, nodejs
 , darwin
 , remarshal
 , ttfautohint-nox
@@ -69,7 +67,6 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-Ncf07ggyOnz/2SpgdmaYS2X/8Bad+J2sz8Yyx9Iri3E=";
 
   nativeBuildInputs = [
-    nodejs
     remarshal
     ttfautohint-nox
   ] ++ lib.optionals stdenv.isDarwin [
