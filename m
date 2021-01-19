From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <user8715@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/games/itch/default.nix
Date: Tue, 19 Jan 2021 20:26:41 +0000
Message-ID: <110012.patch.294f90ebca88@nixpkgs.nixlore.dev>
In-Reply-To: <110012@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012/commits/294f90ebca88dc389e8adf8db7628fd08caabaeb
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/itch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
index 22d83f498e55..3937cf7cb70d 100644
--- a/pkgs/games/itch/default.nix
+++ b/pkgs/games/itch/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   #   '';
   # };
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://itch.io";
     description =
       "A desktop application that you can download and run games from itch.io with.";
