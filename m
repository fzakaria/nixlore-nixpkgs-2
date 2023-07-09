From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zigHook: remove badPlatforms
Date: Sun, 09 Jul 2023 03:20:54 +0000
Message-ID: <242397.patch.f5020b57c0a2@nixpkgs.nixlore.dev>
In-Reply-To: <242397@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397/commits/f5020b57c0a204052e97856fc4a74dbfa8d712ed
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because zig itself doesn't set it by default.
---
 pkgs/development/compilers/zig/hook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index 66b289695b01..df6304a34378 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -12,6 +12,6 @@ makeSetupHook {
 
   meta = {
     description = "A setup hook for using the Zig compiler in Nixpkgs";
-    inherit (zig.meta) maintainers platforms badPlatforms broken;
+    inherit (zig.meta) maintainers platforms broken;
   };
 } ./setup-hook.sh
