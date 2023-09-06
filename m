From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] odpic: drop myself as a maintainer
Date: Wed, 06 Sep 2023 18:32:09 +0000
Message-ID: <253679.patch.1d1a8f9dd2f6@nixpkgs.nixlore.dev>
In-Reply-To: <253679@nixpkgs.nixlore.dev>
References: <253679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253679/commits/1d1a8f9dd2f6a73e41a6dd10950cb9c1bec6ca48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not personally connecting to Oracle Databases much these days.
---
 pkgs/development/libraries/odpic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
index ccfe2b32a722..aee255fd9612 100644
--- a/pkgs/development/libraries/odpic/default.nix
+++ b/pkgs/development/libraries/odpic/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Oracle ODPI-C library";
     homepage = "https://oracle.github.io/odpi/";
-    maintainers = with maintainers; [ mkazulak flokli ];
+    maintainers = with maintainers; [ mkazulak ];
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
     hydraPlatforms = [ ];
