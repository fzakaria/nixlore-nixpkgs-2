From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] php.extensions.ast: 1.0.10 -> 1.0.12
Date: Thu, 01 Jul 2021 06:21:17 +0000
Message-ID: <128850.patch.0c09dcb45f18@nixpkgs.nixlore.dev>
In-Reply-To: <128850@nixpkgs.nixlore.dev>
References: <128850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128850/commits/0c09dcb45f18fcc328d18809120ae20f3fc1d3d3
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c082df8e6284b668b2e19bb40e69d782f14afc7a)
---
 pkgs/development/php-packages/ast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/ast/default.nix b/pkgs/development/php-packages/ast/default.nix
index fb609b9f04f2..cc3c21c92b71 100644
--- a/pkgs/development/php-packages/ast/default.nix
+++ b/pkgs/development/php-packages/ast/default.nix
@@ -3,8 +3,8 @@
 buildPecl {
   pname = "ast";
 
-  version = "1.0.10";
-  sha256 = "13s5r1szd80g1mqickghdd38mvjkwss221322mmbrykcfgp4fs30";
+  version = "1.0.12";
+  sha256 = "1mcfx989yrakixlsx2d8v6kyxawfwhig4mra9ccpjasfhad0d31x";
 
   meta.maintainers = lib.teams.php.members;
 }
