From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/os-specific/darwin/yabai/default.nix
Date: Thu, 11 Aug 2022 14:55:41 +0000
Message-ID: <186108.patch.4132b7e11874@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108/commits/4132b7e118743eeb020d6d753f4e7359d5b186a9
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index a164950d30a4..c92d6adac59a 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   '' + lib.optionalString (stdenv.system == "aarch64-darwin") ''
       --replace "-arch x86_64" ""
   '' + lib.optionalString (stdenv.system == "x86_64-darwin") ''
-    --replace "-arch arm64e" ""
+    --replace "-arch arm64e" "" \
     --replace "-arch arm64" ""
   '';
 
