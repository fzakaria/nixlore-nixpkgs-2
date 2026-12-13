From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/83] sc-controller: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:07 +0000
Message-ID: <601939.patch.3d9cd3ceae58@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/3d9cd3ceae58a04c613848de10c512e25b1178f8
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: If9b91e3649a94ddefe61c5f7c3a2d4cb6a6a6964
---
 pkgs/by-name/sc/sc-controller/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index bbdc47f65bf7..4680728622d7 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -98,8 +98,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ln -s build/lib.*/*.so -t .
   '';
 
-  doInstallCheck = true;
-
   meta = {
     homepage = "https://github.com/C0rn3j/sc-controller";
     # donations: https://www.patreon.com/kozec
