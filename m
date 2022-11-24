From: "ARC" <63401009+Grubben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixed version number
Date: Thu, 24 Nov 2022 17:56:54 +0000
Message-ID: <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
In-Reply-To: <202714@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714/commits/00d09000d76b95a335cbdeddd3f8a2d1d9e57a9b
X-GitHub-Login: Grubben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/development/libraries/nyan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
index 80b1eefbdf20..3b7399082201 100644
--- a/pkgs/development/libraries/nyan/default.nix
+++ b/pkgs/development/libraries/nyan/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "nyan";
-  version = "0.2.0";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "SFTtech";
