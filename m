From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] lightworks: add me as a maintainer
Date: Sat, 12 Jun 2021 10:18:25 +0000
Message-ID: <126655.patch.089308ac910b@nixpkgs.nixlore.dev>
In-Reply-To: <126655@nixpkgs.nixlore.dev>
References: <126655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126655/commits/089308ac910b2cc5539c3953e95c630ef0f4b159
X-GitHub-Login: htower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ccb691c7d156f26857159d324b788c0e3789322a)
---
 pkgs/applications/video/lightworks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
index 9fcf40ec0a5e..ecc5a6491dd5 100644
--- a/pkgs/applications/video/lightworks/default.nix
+++ b/pkgs/applications/video/lightworks/default.nix
@@ -85,7 +85,7 @@ in buildFHSUserEnv {
     description = "Professional Non-Linear Video Editor";
     homepage = "https://www.lwks.com/";
     license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.antonxy ];
+    maintainers = with lib.maintainers; [ antonxy vojta001 ];
     platforms = [ "x86_64-linux" ];
   };
 }
