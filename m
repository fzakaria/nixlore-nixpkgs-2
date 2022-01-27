From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] teams: specify supported platforms more precisely
Date: Thu, 27 Jan 2022 14:00:42 +0000
Message-ID: <157006.patch.a5607d59122b@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/a5607d59122be8763cc021c9ecbf86cc2f77d77f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Olli Helenius <liff@iki.fi>
---
 .../networking/instant-messengers/teams/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index bb3956d0339f..98e4875b55ef 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -29,7 +29,7 @@ let
     downloadPage = "https://teams.microsoft.com/downloads";
     license = licenses.unfree;
     maintainers = [ maintainers.liff ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 
   linux = stdenv.mkDerivation rec {
