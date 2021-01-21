From: "viric" <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/dduper/default.nix
Date: Thu, 21 Jan 2021 21:18:27 +0000
Message-ID: <110393.patch.91ea8121bbc2@nixpkgs.nixlore.dev>
In-Reply-To: <110393@nixpkgs.nixlore.dev>
References: <110393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110393/commits/91ea8121bbc2989f127ae00af4f64a1eeac9708a
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/filesystems/dduper/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
index c1ae56d5dfe4..fb77e3aa407c 100644
--- a/pkgs/tools/filesystems/dduper/default.nix
+++ b/pkgs/tools/filesystems/dduper/default.nix
@@ -44,8 +44,7 @@ python3Packages.buildPythonPackage rec {
   doCheck = false;
   dontUseSetuptoolsBuild = true;
   dontUsePipInstall = true;
-
-  buildPhase = ":";
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/bin
