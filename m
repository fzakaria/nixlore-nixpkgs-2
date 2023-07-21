From: "Jack Kavanagh" <jackkav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Fri, 21 Jul 2023 00:02:36 +0000
Message-ID: <244595.patch.52bb6d0f6e02@nixpkgs.nixlore.dev>
In-Reply-To: <244595@nixpkgs.nixlore.dev>
References: <244595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244595/commits/52bb6d0f6e02baa3cd667142bde83a4d35cd72c2
X-GitHub-Login: jackkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: James Taranto <taranto.james@gmail.com>
---
 pkgs/applications/video/stremio-service/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/stremio-service/default.nix b/pkgs/applications/video/stremio-service/default.nix
index 410bd28f12c3..01fc04f702ef 100644
--- a/pkgs/applications/video/stremio-service/default.nix
+++ b/pkgs/applications/video/stremio-service/default.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     '';
   };
 
-  cargoBuildFeatures = [ "offline-build" "bundled" ];
+  buildFeatures = [ "offline-build" "bundled" ];
   doCheck = false;
   cargoCheckFeatures = [ "offline-build" "bundled" ];
   cargoSha256 = "sha256-aHIkHw2KvveuURq5yvSLXACIinQF89ZtHuV5o2fJmks=";
