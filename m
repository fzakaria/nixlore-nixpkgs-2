From: "Benjamin Grosse" <ste3ls@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/pi/pista/package.nix
Date: Tue, 02 Aug 2022 08:02:12 +0000
Message-ID: <184768.patch.aef2ad2741e7@nixpkgs.nixlore.dev>
In-Reply-To: <184768@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768/commits/aef2ad2741e7841b7e61c9aa7accc0c0ff94c584
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/pi/pista/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
index 23c4ace9977b..4362b68aa400 100644
--- a/pkgs/by-name/pi/pista/package.nix
+++ b/pkgs/by-name/pi/pista/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
     zlib
   ];
-
+  doCheck = false; # no tests
   meta = {
     description = "Simple {bash, zsh} prompt for programmers";
     homepage = "https://github.com/oppiliappan/pista";
