From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] papermc: 1.17.1r97 -> 1.17.1r399
Date: Sun, 12 Dec 2021 01:47:01 +0000
Message-ID: <150354.patch.2f6c77b730a0@nixpkgs.nixlore.dev>
In-Reply-To: <150354@nixpkgs.nixlore.dev>
References: <150354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150354/commits/2f6c77b730a046c78dabe7ae7ce34f8441ca17b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f994bbb83f3d2fe3053b9bd16f25689b76e9356f)
---
 pkgs/games/papermc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 6740b51cfd92..5b149a462c21 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, bash, jre }:
 let
   mcVersion = "1.17.1";
-  buildNum = "97";
+  buildNum = "399";
   jar = fetchurl {
     url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
-    sha256 = "sha256:0d7q6v5w872phcgkha7j5sxniqq9wqbh1jxdvyvy6d2jl74g1gzw";
+    sha256 = "sha256-Vkvzp41nSsgoJLHcL846kHLf/yaehyNnNUqDq00G4nw=";
   };
 in stdenv.mkDerivation {
   pname = "papermc";
