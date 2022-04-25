From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo
Date: Mon, 25 Apr 2022 00:27:22 +0000
Message-ID: <170165.patch.fd595b397244@nixpkgs.nixlore.dev>
In-Reply-To: <170165@nixpkgs.nixlore.dev>
References: <170165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170165/commits/fd595b397244d6f2ffb140acd49a6ca287dfca43
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/simpleitk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
index 44d8809f774c..9573afda0b30 100644
--- a/pkgs/development/libraries/simpleitk/default.nix
+++ b/pkgs/development/libraries/simpleitk/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "simpleitk";
   version = "2.1.1";
 
-  output = [ "out" "dev" ];
+  outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "SimpleITK";
