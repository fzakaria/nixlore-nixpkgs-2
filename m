From: "Jade" <obsidianical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] karton: init at 2.0.0
Date: Sun, 05 Mar 2023 18:06:48 +0000
Message-ID: <219719.patch.7f34cb9e6cb0@nixpkgs.nixlore.dev>
In-Reply-To: <219719@nixpkgs.nixlore.dev>
References: <219719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219719/commits/7f34cb9e6cb0711b0e33ed397ea569be552a1f03
X-GitHub-Login: schrottkatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jade <git@schrottkatze.de>
---
 pkgs/servers/karton/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/karton/default.nix b/pkgs/servers/karton/default.nix
index 04a6083bde2e..5796dfdb3e2a 100644
--- a/pkgs/servers/karton/default.nix
+++ b/pkgs/servers/karton/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-MzRpLGHDtF1PumS0L1H26EH257PZnTPNw/8Fip3FTn4=";
 
   meta = with lib; {
-    description = "A lightweight pastebin application written in rust. Forked from MicroBin.";
+    description = "A lightweight pastebin application written in rust and a fork from microbin";
     homepage = "https://gitlab.com/obsidianical/microbin";
     license = licenses.bsd3;
     maintainers = with maintainers; [ schrottkatze ];
