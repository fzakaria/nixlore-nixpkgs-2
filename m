From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_workout-tracker:_2.12.0_=E2=86=92_2.12.2?=
Date: Sun, 13 Dec 2026 13:59:36 +0000
Message-ID: <601868.patch.757ea71f6e09@nixpkgs.nixlore.dev>
In-Reply-To: <601868@nixpkgs.nixlore.dev>
References: <601868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601868/commits/757ea71f6e09e74d9ea38987544b754108d21b2f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index a0ac630eee1d..66784499b2a2 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "workout-tracker";
-  version = "2.12.0";
+  version = "2.12.2";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     tag = "v${version}";
-    hash = "sha256-X7YrWr31NiOZ1Wz7K7PENLgzJE8Us1qrs0GodaBGL30=";
+    hash = "sha256-bhij/5HXHKmNXjJS6kVkv7VE4e3VrA/dWOxhqpkCVx4=";
   };
 
   assets = buildNpmPackage {
@@ -35,7 +35,7 @@ in
 buildGoModule {
   inherit pname version src;
 
-  vendorHash = "sha256-a9Ni9xOXq7Dq4kUPJdorXF/ocCi6DK5iMFObH6I8hds=";
+  vendorHash = "sha256-YyX6yjTJuWJZ4HJVka8M3B+GUK4pzGLpaFSCmzOvQ84=";
 
   postPatch = ''
     rm -r assets
