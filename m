From: "TilCreator J" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libclc: Change name to pname
Date: Thu, 28 Jan 2021 22:40:34 +0000
Message-ID: <111065.patch.148815bf3c81@nixpkgs.nixlore.dev>
In-Reply-To: <111065@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065/commits/148815bf3c81ef421a233b708b588cd56d7d5af5
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/libclc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
index 065cb26a0e1f..02b526012722 100644
--- a/pkgs/development/libraries/libclc/default.nix
+++ b/pkgs/development/libraries/libclc/default.nix
@@ -7,7 +7,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "libclc";
+  pname = "libclc";
   version = "11.0.1";
 
   src = fetchFromGitHub {
