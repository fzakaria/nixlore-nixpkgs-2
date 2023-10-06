From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/tests/legit: fix eval
Date: Fri, 06 Oct 2023 21:18:50 +0000
Message-ID: <259460.patch.16753291fae4@nixpkgs.nixlore.dev>
In-Reply-To: <259460@nixpkgs.nixlore.dev>
References: <259460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259460/commits/16753291fae405d829174b1c5e23ff63f9582f65
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/legit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/legit.nix b/nixos/tests/legit.nix
index 3eb3f5035699..a71fb1743c76 100644
--- a/nixos/tests/legit.nix
+++ b/nixos/tests/legit.nix
@@ -8,7 +8,7 @@ in
   meta.maintainers = [ lib.maintainers.ratsclub ];
 
   nodes = {
-    server = { config, pkgs }: {
+    server = { config, pkgs, ... }: {
       services.legit = {
         enable = true;
         settings = {
