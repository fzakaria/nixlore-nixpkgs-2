From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-11-27 -> 0-unstable-2026-12-11
Date: Sat, 12 Dec 2026 23:03:40 +0000
Message-ID: <601579.patch.922b7c232b1e@nixpkgs.nixlore.dev>
In-Reply-To: <601579@nixpkgs.nixlore.dev>
References: <601579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601579/commits/922b7c232b1eed95b0cc9f8c3fe974d227b358e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index b056150ac8b4..9d9ffe0ad9b9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "b76bfc5f3ea1e4894aa4dda5682cb3326d977921";
-    hash = "sha256-jnIqnViP2HXp2U1rYvYLFgugbF2R3+XYg3Yq9MHsKh8=";
+    rev = "fc934583efbb799a79ff90c952e8d9740fc1f1ac";
+    hash = "sha256-6siXUZ6W0LfBJHomFj2pdvU6pMR/YhPmYDJ/SamyA4A=";
   };
 
   extraBuildInputs = lib.optionals withHw [
