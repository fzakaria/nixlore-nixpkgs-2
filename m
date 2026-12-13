From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasks: 0.4.2 -> 0.4.3
Date: Sun, 13 Dec 2026 07:42:01 +0000
Message-ID: <601728.patch.3dae6371edef@nixpkgs.nixlore.dev>
In-Reply-To: <601728@nixpkgs.nixlore.dev>
References: <601728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601728/commits/3dae6371edef0cece8d3a9052c4138d2091446f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tasks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index cb23b06a4011..b625785d9dad 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tasks";
-  version = "0.4.2";
+  version = "0.4.3";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cosmic-utils";
     repo = "cosmic-ext-tasks";
     tag = finalAttrs.version;
-    hash = "sha256-wC4HEwgRpXjl457Zq+ZyuXizj4QNkbGNHbX14NMFLoc=";
+    hash = "sha256-oveTKgALyB/igXnw3REA1BmRq5K6pF5nh5v2Gb+oNj8=";
   };
 
-  cargoHash = "sha256-qllm4M6NTqbaCrJ5BQl9T6uh9sHLzeQBU6pe8t4yxy8=";
+  cargoHash = "sha256-1ticLNUHsr+AvnT6AfO+uCDQNAxHB/ifL8C2/E+9wGA=";
 
   nativeBuildInputs = [
     libcosmicAppHook
