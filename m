From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sat, 23 Apr 2022 00:22:59 +0000
Message-ID: <169875.patch.568110b34f7a@nixpkgs.nixlore.dev>
In-Reply-To: <169875@nixpkgs.nixlore.dev>
References: <169875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169875/commits/568110b34f7a1c8378291b67aaf771e2d969759f
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/graphics/pngtools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/pngtools/default.nix b/pkgs/tools/graphics/pngtools/default.nix
index 0f380c70a385..9bbd1eea4090 100644
--- a/pkgs/tools/graphics/pngtools/default.nix
+++ b/pkgs/tools/graphics/pngtools/default.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/mikalstill/pngtools";
     description = "PNG manipulation tools";
     maintainers = with maintainers; [ zendo ];
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
   };
 }
