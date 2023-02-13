From: "Yan" <yanabuarab@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mongoc: formatting
Date: Mon, 13 Feb 2023 21:34:35 +0000
Message-ID: <216226.patch.b8eadbe19ff8@nixpkgs.nixlore.dev>
In-Reply-To: <216226@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226/commits/b8eadbe19ff82b4c13d6ac53569f8f5306f51447
X-GitHub-Login: tux1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mongoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
index 80bb9633737a..162744776359 100644
--- a/pkgs/development/libraries/mongoc/default.nix
+++ b/pkgs/development/libraries/mongoc/default.nix
@@ -14,7 +14,7 @@
 }:
 let
   inherit (darwin.apple_sdk.frameworks) Security;
-in  
+in
 stdenv.mkDerivation rec {
   pname = "mongoc";
   version = "1.23.2";
