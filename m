From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] misc-gitology: Versions start with a digit
Date: Mon, 28 Aug 2023 17:32:49 +0000
Message-ID: <252010.patch.7c4d31d327f8@nixpkgs.nixlore.dev>
In-Reply-To: <252010@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010/commits/7c4d31d327f88f88258e69beaed6aec3c35b5d61
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/mi/misc-gitology/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/misc-gitology/package.nix b/pkgs/by-name/mi/misc-gitology/package.nix
index c3365b575a8a6..0f13d229b2cf5 100644
--- a/pkgs/by-name/mi/misc-gitology/package.nix
+++ b/pkgs/by-name/mi/misc-gitology/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation {
   pname = "misc-gitology";
-  version = "unstable-2024-08-26";
+  version = "0-unstable-2024-08-26";
 
   src = fetchFromGitHub {
     owner = "da-x";
