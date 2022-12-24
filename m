From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libva1-minimal: 1.8.3 -> 2.16.0
Date: Sat, 24 Dec 2022 08:37:15 +0000
Message-ID: <207533.patch.50dd09fb1c42@nixpkgs.nixlore.dev>
In-Reply-To: <207533@nixpkgs.nixlore.dev>
References: <207533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207533/commits/50dd09fb1c421496e90da9f57628d10c4be387e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index b3ad61d4b283..85be13ba814a 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libva" + lib.optionalString minimal "-minimal";
-  version = "1.8.3";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libva";
     rev = version;
-    sha256 = "sha256-ur59cqdZqXIY2dDUSie9XsxyRomVBxIW2IVKAgWYC38=";
+    sha256 = "sha256-HTwJQpDND4PjiNpUjHtTgkQdkahm2BUe71UDRQpvo6M=";
   };
 
   outputs = [ "dev" "out" ];
