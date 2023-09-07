From: "heyimnova" <git@heyimnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: 7.14.4 -> 7.20.11
Date: Thu, 07 Sep 2023 04:56:23 +0000
Message-ID: <253785.patch.c75abde96197@nixpkgs.nixlore.dev>
In-Reply-To: <253785@nixpkgs.nixlore.dev>
References: <253785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253785/commits/c75abde9619775e0cbf95700d496a5467fce48dd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9872083570f2f6c35302284896b4235fa043500d)
---
 pkgs/games/grapejuice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 9d401cb6162d..0587b4366186 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -20,13 +20,13 @@
 
 python3Packages.buildPythonApplication rec  {
   pname = "grapejuice";
-  version = "7.14.4";
+  version = "7.20.11";
 
   src = fetchFromGitLab {
     owner = "BrinkerVII";
     repo = "grapejuice";
     rev = "v${version}";
-    hash = "sha256-CWTnofJXx9T/hGXx3rdephXHjpiVRdFEJQ1u2v6n7yo=";
+    hash = "sha256-sDw67Xseeak1v5x0daznfdeNQahDTj21AVvXmuZlsgg=";
   };
 
   nativeBuildInputs = [
