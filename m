From: "tofixrs" <tofix.rs@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: 3.4.28.1 -> 3.4.29.1
Date: Sat, 22 Jul 2023 15:37:56 +0000
Message-ID: <244850.patch.2e5187d96090@nixpkgs.nixlore.dev>
In-Reply-To: <244850@nixpkgs.nixlore.dev>
References: <244850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244850/commits/2e5187d960905517ebb4142ae56bd60abb1ea4a2
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/atlauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
index 913b4faffb8f..d7ef97657ecd 100644
--- a/pkgs/games/atlauncher/default.nix
+++ b/pkgs/games/atlauncher/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.28.1";
+  version = "3.4.29.1";
 
   src = fetchurl {
     url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
