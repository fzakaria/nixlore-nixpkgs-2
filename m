From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libunibreak: fix version string
Date: Tue, 07 Dec 2021 12:01:59 +0000
Message-ID: <149347.patch.63c8f804aa1d@nixpkgs.nixlore.dev>
In-Reply-To: <149347@nixpkgs.nixlore.dev>
References: <149347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149347/commits/63c8f804aa1dbd6c493c14d7cb519eb2ac48279c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm bot failed successfully in updating the version.
The original upstream uses underscores as separators, whereas Nixpkgs employs dots.
---
 pkgs/development/libraries/libunibreak/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunibreak/default.nix b/pkgs/development/libraries/libunibreak/default.nix
index 4db5f8ae3baa..7dee1d6b1eca 100644
--- a/pkgs/development/libraries/libunibreak/default.nix
+++ b/pkgs/development/libraries/libunibreak/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libunibreak";
-  version = "5_0";
+  version = "5.0";
 
   src = let
       rev_version = lib.replaceStrings ["."] ["_"] version;
