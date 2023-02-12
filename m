From: "FineFindus" <63370021+FineFindus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eyedropper: update description
Date: Sun, 12 Feb 2023 18:41:18 +0000
Message-ID: <216041.patch.f182923bf097@nixpkgs.nixlore.dev>
In-Reply-To: <216041@nixpkgs.nixlore.dev>
References: <216041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216041/commits/f182923bf097f622a1dbd38ee682375d0dd37219
X-GitHub-Login: FineFindus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description changed and no longer described the project correctly.
---
 pkgs/applications/graphics/eyedropper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/eyedropper/default.nix b/pkgs/applications/graphics/eyedropper/default.nix
index 8b4411ad04b3..d088f633c3f3 100644
--- a/pkgs/applications/graphics/eyedropper/default.nix
+++ b/pkgs/applications/graphics/eyedropper/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "An easy-to-use color picker and editor";
+    description = "A powerful color picker and formatter";
     homepage = "https://github.com/FineFindus/eyedropper";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
