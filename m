From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add changelog to correct package
Date: Wed, 04 Jan 2023 04:50:50 +0000
Message-ID: <208975.patch.1bdcdba0baaa@nixpkgs.nixlore.dev>
In-Reply-To: <208975@nixpkgs.nixlore.dev>
References: <208975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208975/commits/1bdcdba0baaa5e00f1862cc4ba227a6f7383a2f7
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/maestro/default.nix | 1 +
 pkgs/development/tools/ktlint/default.nix   | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/maestro/default.nix b/pkgs/development/mobile/maestro/default.nix
index c935671c9318..cbcbb619585e 100644
--- a/pkgs/development/mobile/maestro/default.nix
+++ b/pkgs/development/mobile/maestro/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     homepage = "https://maestro.mobile.dev/";
     license = licenses.asl20;
     platforms = lib.platforms.all;
+    changelog = "https://github.com/mobile-dev-inc/maestro/blob/main/CHANGELOG.md";
     maintainers = with maintainers; [ SubhrajyotiSen ];
   };
 }
diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
index c178e2f63106..e80e4c8b4d44 100644
--- a/pkgs/development/tools/ktlint/default.nix
+++ b/pkgs/development/tools/ktlint/default.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://ktlint.github.io/";
     license = licenses.mit;
     platforms = jre_headless.meta.platforms;
-    changelog = "https://github.com/mobile-dev-inc/maestro/blob/main/CHANGELOG.md";
     maintainers = with maintainers; [ tadfisher SubhrajyotiSen ];
   };
 }
