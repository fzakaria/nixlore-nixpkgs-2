From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jdk: 11_0_11-b1504.13 -> 11_0_13-b1751.19
Date: Tue, 30 Nov 2021 17:10:45 +0000
Message-ID: <148036.patch.adb8421778cf@nixpkgs.nixlore.dev>
In-Reply-To: <148036@nixpkgs.nixlore.dev>
References: <148036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148036/commits/adb8421778cf9a5ae69b9922d4dc45a04e3ae2e5
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index e36dedf3c875..99c1b35eb883 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -2,12 +2,12 @@
 
 openjdk11.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk";
-  version = "11_0_11-b1504.13";
+  version = "11_0_13-b1751.19";
   src = fetchFromGitHub {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    sha256 = "1xpgsgmmj5jp5qyw98hqmik6a7z3hfwmij023ij3qqymyj3nhm2i";
+    sha256 = "sha256-XyoVjOVasw2m/EAFjkcoT3Va1iAWSUsiewgq4PNSAOM=";
   };
   patches = [];
   meta = with lib; {
