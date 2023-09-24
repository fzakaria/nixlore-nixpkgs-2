From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] flexoptix-app: 5.13.4 -> 5.16.0 (#254755)
Date: Sun, 24 Sep 2023 06:33:47 +0000
Message-ID: <257026.patch.72fa3f7241b4@nixpkgs.nixlore.dev>
In-Reply-To: <257026@nixpkgs.nixlore.dev>
References: <257026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257026/commits/72fa3f7241b49ca1cb7bf04682805b4813061ce9
X-GitHub-Login: abhillman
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
