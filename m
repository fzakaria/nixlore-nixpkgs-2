From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vk-bootstrap: fix description typo
Date: Mon, 01 Aug 2022 16:46:09 +0000
Message-ID: <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
In-Reply-To: <184600@nixpkgs.nixlore.dev>
References: <184600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184600/commits/14a7e7154b84367814064573fd20f72da108aae4
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vk-bootstrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vk-bootstrap/default.nix b/pkgs/development/libraries/vk-bootstrap/default.nix
index d45848a46904..8b7ce6cd930a 100644
--- a/pkgs/development/libraries/vk-bootstrap/default.nix
+++ b/pkgs/development/libraries/vk-bootstrap/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "Vulkan Bootstrapping Iibrary";
+    description = "Vulkan Bootstrapping Library";
     license = licenses.mit;
     homepage = "https://github.com/charles-lunarg/vk-bootstrap";
     maintainers = with maintainers; [ shamilton ];
