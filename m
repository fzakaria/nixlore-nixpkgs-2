From: "Robert ar@bash.org.pl Gerus" <ar@bash.org.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solvespace: fix license
Date: Wed, 24 Feb 2021 18:03:38 +0000
Message-ID: <114264.patch.8a1dd9584e78@nixpkgs.nixlore.dev>
In-Reply-To: <114264@nixpkgs.nixlore.dev>
References: <114264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114264/commits/8a1dd9584e78f2f534ffb12285ddceb0407550b4
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/solvespace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/solvespace/default.nix b/pkgs/applications/graphics/solvespace/default.nix
index 87712c95eb2d..b00f7f33210c 100644
--- a/pkgs/applications/graphics/solvespace/default.nix
+++ b/pkgs/applications/graphics/solvespace/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A parametric 3d CAD program";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = [ maintainers.edef ];
     platforms = platforms.linux;
     homepage = "http://solvespace.com";
