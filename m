From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/go-tools/default.nix
Date: Fri, 01 Jul 2022 17:36:37 +0000
Message-ID: <179827.patch.c496c3977a1c@nixpkgs.nixlore.dev>
In-Reply-To: <179827@nixpkgs.nixlore.dev>
References: <179827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179827/commits/c496c3977a1c11b4ae633676818a3dddd45c95ea
X-GitHub-Login: smasher164
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-tools/default.nix b/pkgs/development/tools/go-tools/default.nix
index 24100461c8e3..3890133256ed 100644
--- a/pkgs/development/tools/go-tools/default.nix
+++ b/pkgs/development/tools/go-tools/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
     sha256 = "sha256-pfZv/GZxb7weD+JFGCOknhRCsx8g5puQfpY9lZ4v6Rs=";
   };
 
-  vendorSha256 = "sha256-9SZmLe9yrr5Dig0uGHulxnng6Or7il+/Jjq3I2inc2w=";
+  vendorSha256 = "sha256-19uLCtKuuZoVwC4SUKvYGWi2ryqAQbcKXY1iNjIqyn8=";
 
   excludedPackages = [ "website" ];
 
