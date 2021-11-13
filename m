From: "Thomas Wu" <61684794+ixnij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add "arrch64-darwin" to badPlatforms
Date: Sat, 13 Nov 2021 08:12:55 +0000
Message-ID: <145720.patch.aa5f5658993a@nixpkgs.nixlore.dev>
In-Reply-To: <145720@nixpkgs.nixlore.dev>
References: <145720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145720/commits/aa5f5658993acc6b7d98eebd9eaca3ac747f3c7e
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aarch64-darwin is not supported for chez.
---
 pkgs/development/compilers/chez/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chez/default.nix b/pkgs/development/compilers/chez/default.nix
index c1c8eced83ba..a02256697daf 100644
--- a/pkgs/development/compilers/chez/default.nix
+++ b/pkgs/development/compilers/chez/default.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation rec {
     license      = lib.licenses.asl20;
     maintainers  = with lib.maintainers; [ thoughtpolice ];
     platforms    = lib.platforms.unix;
-    badPlatforms = [ "aarch64-linux" ];
+    badPlatforms = [ "aarch64-linux" "aarch64-darwin" ];
   };
 }
