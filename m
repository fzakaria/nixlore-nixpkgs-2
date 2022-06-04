From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Remove obvious comments from ldflags
Date: Sat, 04 Jun 2022 13:08:19 +0000
Message-ID: <176242.patch.a971eb7ce5fb@nixpkgs.nixlore.dev>
In-Reply-To: <176242@nixpkgs.nixlore.dev>
References: <176242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176242/commits/a971eb7ce5fbafbd59b15abd502a0ff58d013ddd
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/bluetooth/bluewalker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/bluetooth/bluewalker/default.nix b/pkgs/tools/bluetooth/bluewalker/default.nix
index 8cdfca94e28e..8aa113f04513 100644
--- a/pkgs/tools/bluetooth/bluewalker/default.nix
+++ b/pkgs/tools/bluetooth/bluewalker/default.nix
@@ -13,9 +13,9 @@ buildGoModule rec {
 
   vendorSha256 = "189qs6vmx63vwsjmc4qgf1y8xjsi7x6l1f5c3kd8j8jnagl26z4h";
 
-  ldflags = [ # omit some things for a smaller binary
-    "-w" # omit the DWARF symbol table
-    "-s" # omit symbol table and debug info
+  ldflags = [
+    "-w"
+    "-s"
   ];
 
   meta = with lib; {
