From: "t-spr" <tspr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libcs50: init at 11.0.2
Date: Mon, 29 May 2023 14:16:41 +0000
Message-ID: <234804.patch.3c389546e505@nixpkgs.nixlore.dev>
In-Reply-To: <234804@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804/commits/3c389546e505d316adc82e1fb5d5172a74a01f1c
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcs50/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
index 59cc4feacd71..14c8190ccbf2 100644
--- a/pkgs/development/libraries/libcs50/default.nix
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "libcs50";
-    rev = "refs/tags/v${finalAttrs.version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
   };
 
