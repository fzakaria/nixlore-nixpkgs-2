From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fontmatrix: 0.6.0-qt5 -> 0.6.0
Date: Wed, 23 Aug 2023 11:49:15 +0000
Message-ID: <250964.patch.ba4baedc0198@nixpkgs.nixlore.dev>
In-Reply-To: <250964@nixpkgs.nixlore.dev>
References: <250964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250964/commits/ba4baedc0198230b63cb1ac63236f0e179934937
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fcoiffie/fontmatrix/compare/1ff8382d8c85c18d9962918f461341ff4fe21993...v0.6.0
---
 pkgs/applications/graphics/fontmatrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/fontmatrix/default.nix b/pkgs/applications/graphics/fontmatrix/default.nix
index 3c67b11844d07..1b0121a16c953 100644
--- a/pkgs/applications/graphics/fontmatrix/default.nix
+++ b/pkgs/applications/graphics/fontmatrix/default.nix
@@ -2,7 +2,7 @@
 
 mkDerivation rec {
   pname = "fontmatrix";
-  version = "0.6.0-qt5";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "fcoiffie";
