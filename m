From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] networkmanager: rename networking to services
Date: Fri, 04 Nov 2022 09:57:34 +0000
Message-ID: <199494.patch.c283b6439fed@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/c283b6439fed547c816a1353da2c39079f37acbb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 0aa301251bb6..ee4eb36b472a 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -136,7 +136,7 @@ in {
 
   options = {
 
-    networking.networkmanager = {
+    services.networkmanager = {
 
       enable = mkOption {
         type = types.bool;
