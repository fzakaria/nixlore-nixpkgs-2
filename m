From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-12-02 -> 0-unstable-2026-12-12
Date: Sun, 13 Dec 2026 11:15:09 +0000
Message-ID: <601804.patch.993cc6f342e8@nixpkgs.nixlore.dev>
In-Reply-To: <601804@nixpkgs.nixlore.dev>
References: <601804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601804/commits/993cc6f342e80e78757a99fb25165f020a0bd152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index 3f740e9c2f14..d6b7647f551a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "ecd369ff8dc5f41c450b88ef11bc0aed091bb064";
-    hash = "sha256-V3BtZR10f8PET/hUB9F1Y30lEIoNY0/VmpBq6iGtUic=";
+    rev = "3ca60892cc2d852cec41a49f9398ec0cf22ed15b";
+    hash = "sha256-77VchoBnMh3y722XhAlK8RLNZQyUjKWMhrcg00+DmIc=";
     fetchSubmodules = true;
   };
 
