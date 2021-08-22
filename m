From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskopen: 1.1.4 -> 1.1.5
Date: Sun, 22 Aug 2021 04:16:47 +0000
Message-ID: <135179.patch.5ad725729fd6@nixpkgs.nixlore.dev>
In-Reply-To: <135179@nixpkgs.nixlore.dev>
References: <135179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135179/commits/5ad725729fd62ae3c3d39f26e76ba197950da3c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/taskopen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
index 8933faf5fb01..91790359af4e 100644
--- a/pkgs/applications/misc/taskopen/default.nix
+++ b/pkgs/applications/misc/taskopen/default.nix
@@ -1,10 +1,10 @@
 { fetchurl, lib, stdenv, makeWrapper, which, perl, perlPackages }:
 
 stdenv.mkDerivation {
-  name = "taskopen-1.1.4";
+  name = "taskopen-1.1.5";
   src = fetchurl {
-    url = "https://github.com/ValiValpas/taskopen/archive/v1.1.4.tar.gz";
-    sha256 = "774dd89f5c92462098dd6227e181268e5ec9930bbc569f25784000df185c71ba";
+    url = "https://github.com/ValiValpas/taskopen/archive/v1.1.5.tar.gz";
+    sha256 = "sha256-7fncdt1wCJ4zNLrCf93yRFD8Q4XQ3DCJ1+zJg9Gcl3w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
