From: "David Pfahler" <pfahler.david@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix hash of catch2_3 version 3.4.0
Date: Wed, 09 Aug 2023 07:15:31 +0000
Message-ID: <248096.patch.34b66b32990d@nixpkgs.nixlore.dev>
In-Reply-To: <248096@nixpkgs.nixlore.dev>
References: <248096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248096/commits/34b66b32990d0bcd349a6b1cb3592d3c7c7a53eb
X-GitHub-Login: theShmoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/catch2/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
index 039901427242..f064eb7a4fdb 100644
--- a/pkgs/development/libraries/catch2/3.nix
+++ b/pkgs/development/libraries/catch2/3.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "catchorg";
     repo = "Catch2";
     rev = "v${version}";
-    hash = "sha256-EikouBS3VxcxbHGvab0rQzh2Q7oHam7BbniCv7LfrLs=";
+    hash = "sha256-DqGGfNjKPW9HFJrX9arFHyNYjB61uoL6NabZatTWrr0=";
   };
 
   nativeBuildInputs = [
