From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer2: 2.0.13 -> 2.0.14
Date: Tue, 08 Jun 2021 12:14:52 +0000
Message-ID: <126204.patch.7b0273956c75@nixpkgs.nixlore.dev>
In-Reply-To: <126204@nixpkgs.nixlore.dev>
References: <126204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126204/commits/7b0273956c754b4f7cb770e62680306716b378cf
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 7edef7cb47af..cdd77f0ae998 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -88,12 +88,12 @@ in
     };
 
     composer2 = mkDerivation rec {
-      version = "2.0.13";
+      version = "2.0.14";
       pname = "composer";
 
       src = pkgs.fetchurl {
         url = "https://getcomposer.org/download/${version}/composer.phar";
-        sha256 = "sha256-EW/fB8ySavZGY1pqvJLYiv97AqXcNlOPgcUKfSc2bb8=";
+        sha256 = "sha256-KUVLQVWJaMpjS/Xi1NB/8iddkbY3p216BeZ0fTbdNHM=";
       };
 
       dontUnpack = true;
