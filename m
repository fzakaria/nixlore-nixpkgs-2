From: "Vera Aguilera Puerto" <gradientvera@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-station-14-launcher: 0.22.1 -> 0.24.0
Date: Fri, 13 Oct 2023 11:13:44 +0000
Message-ID: <260868.patch.dd8a65bb797c@nixpkgs.nixlore.dev>
In-Reply-To: <260868@nixpkgs.nixlore.dev>
References: <260868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260868/commits/dd8a65bb797c23e339720408ac7c5069f2cd5e8e
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../space-station-14-launcher/space-station-14-launcher.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
index 9d598798defe..8d1078a8a01f 100644
--- a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
+++ b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
@@ -31,7 +31,7 @@
 , gdk-pixbuf
 }:
 let
-  version = "0.22.1";
+  version = "0.24.0";
   pname = "space-station-14-launcher";
 in
 buildDotnetModule rec {
@@ -44,7 +44,7 @@ buildDotnetModule rec {
     owner = "space-wizards";
     repo = "SS14.Launcher";
     rev = "v${version}";
-    hash = "sha256-I+Kj8amgFxT6yEXI5s1y0n1rgfzIrLtMOkYjguu6wpo=";
+    hash = "sha256-n0OiNxw9QDibX5HBSzq6jdOxyUd0bPkjKd+mtb/S/BY=";
     fetchSubmodules = true;
   };
 
