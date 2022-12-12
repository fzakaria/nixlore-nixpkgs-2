From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.c2nim: 0.9.18 -> 0.9.19
Date: Mon, 12 Dec 2022 20:13:36 +0000
Message-ID: <205829.patch.41890b04c4c6@nixpkgs.nixlore.dev>
In-Reply-To: <205829@nixpkgs.nixlore.dev>
References: <205829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205829/commits/41890b04c4c68d0793e8d1369820346147805f85
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/c2nim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/c2nim/default.nix b/pkgs/development/nim-packages/c2nim/default.nix
index 408e4fbee96e..c748883dbbc8 100644
--- a/pkgs/development/nim-packages/c2nim/default.nix
+++ b/pkgs/development/nim-packages/c2nim/default.nix
@@ -2,13 +2,13 @@
 
 buildNimPackage rec {
   pname = "c2nim";
-  version = "0.9.18";
+  version = "0.9.19";
   nimBinOnly = true;
   src = fetchFromGitHub {
     owner = "nim-lang";
     repo = pname;
     rev = version;
-    hash = "sha256-127ux36mfC+PnS2HIQffw+z0TSvzdQXnKRxqYV3XahU=";
+    hash = "sha256-E8sAhTFIWAnlfWyuvqK8h8g7Puf5ejLEqgLNb5N17os=";
   };
   meta = with lib;
     src.meta // {
