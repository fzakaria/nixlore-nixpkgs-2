From: "Milan" <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/aliases.nix
Date: Sun, 20 Dec 2020 20:01:21 +0000
Message-ID: <107281.patch.f4acaa74d31a@nixpkgs.nixlore.dev>
In-Reply-To: <107281@nixpkgs.nixlore.dev>
References: <107281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107281/commits/f4acaa74d31a0191a8e3200a63837c10af7c2659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad110109322b..de46029bb3ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -881,7 +881,7 @@ mapAliases ({
 
   /* https://github.com/NixOS/nixpkgs/issues/107280 */
   deluge-1_x = lib.trivial.warn ''
-    Deluge 1.x will be removed in NixOS 21.09. Please back up your configuration
+    Deluge 1.x will be removed in NixOS 21.11. Please back up your configuration
     directory and upgrade to Deluge 2.x. In case you are using the services.deluge module
     this is done by setting `services.deluge.package = pkgs.deluge-2_x;`.
     For more information visit https://github.com/NixOS/nixpkgs/issues/107280
