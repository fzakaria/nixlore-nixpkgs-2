From: "skorpy" <skorpy@frankfurt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexoptix-app: 5.13.4 -> 5.16.0
Date: Tue, 12 Sep 2023 13:29:58 +0000
Message-ID: <254755.patch.62570b63c377@nixpkgs.nixlore.dev>
In-Reply-To: <254755@nixpkgs.nixlore.dev>
References: <254755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254755/commits/62570b63c37752c0aaaa42ae17f62bc78acc434b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: skorpy <skorpy@frankfurt.ccc.de>
(cherry picked from commit e656f0015562c901695d4839dbff4b0476075150)
---
 pkgs/tools/misc/flexoptix-app/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/flexoptix-app/default.nix b/pkgs/tools/misc/flexoptix-app/default.nix
index 4cd81c8c640f..6a44f8511a08 100644
--- a/pkgs/tools/misc/flexoptix-app/default.nix
+++ b/pkgs/tools/misc/flexoptix-app/default.nix
@@ -1,11 +1,11 @@
 { lib, appimageTools, fetchurl, nodePackages }: let
   pname = "flexoptix-app";
-  version = "5.13.4";
+  version = "5.16.0-latest";
 
   src = fetchurl {
     name = "${pname}-${version}.AppImage";
     url = "https://flexbox.reconfigure.me/download/electron/linux/x64/FLEXOPTIX%20App.${version}.AppImage";
-    hash = "sha256-W+9KmKZ1bPfQfv1DXCJrIswriw4ivBVZPW81tfvRBc0=";
+    hash = "sha256-A10r8IUB3zWKWmjen90vLXPF7V/Cgo+DhFn/Hsc1Nhg=";
   };
 
   udevRules = fetchurl {
