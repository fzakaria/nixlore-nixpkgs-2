From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swiftlinit: init at 0.52.4
Date: Fri, 18 Aug 2023 21:11:10 +0000
Message-ID: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
In-Reply-To: <250032@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032/commits/c280d51d4333c3cc8686cb00ef403d2fc2ea8765
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/swiftlint/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
index 6651dfe43f6b..02b2965a09c2 100644
--- a/pkgs/development/tools/swiftlint/default.nix
+++ b/pkgs/development/tools/swiftlint/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -m755 -D ./swiftlint-${version}-macos/bin/swiftlint $out/bin/swiftlint
   '';
-  
+
   meta = with lib; {
     description = "A tool to enforce Swift style and conventions";
     homepage = "https://github.com/realm/SwiftLint";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b551255412b..d68dca07e008 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20096,7 +20096,7 @@ with pkgs;
   swiftformat = callPackage ../development/tools/swiftformat { };
 
   swiftlint = callPackage ../development/tools/swiftlint { };
-  
+
   symfony-cli = callPackage ../development/tools/symfony-cli { };
 
   swiftshader = callPackage ../development/libraries/swiftshader { stdenv = gcc10StdenvCompat; };
