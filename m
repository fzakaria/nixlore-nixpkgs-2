From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flyctl: 0.1.56 -> 0.1.64
Date: Sun, 23 Jul 2023 12:04:18 +0000
Message-ID: <245023.patch.c6d323377b47@nixpkgs.nixlore.dev>
In-Reply-To: <245023@nixpkgs.nixlore.dev>
References: <245023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245023/commits/c6d323377b4748821bbbd90b7b08b72e9c03b004
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/flyctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index 907cba187cb5..81e1ff1c2654 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.1.56";
+  version = "0.1.64";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
-    hash = "sha256-Megf4kQ17rwvHKlREzEw7YIibtl/wol0U5bVvPuwxxI=";
+    hash = "sha256-AsgKnvunqgmqtLIfj2wNCCZOnifuSHZ3UF2lXt9D318=";
   };
 
-  vendorHash = "sha256-EI1cyLCiUEkit80gh0BV6Ti8CX8KYuIqz2od7LDLTXg=";
+  vendorHash = "sha256-NeCAHikepWHtRG7zW0h3OYBCN21iThrOfeRub9SMtfU=";
 
   subPackages = [ "." ];
 
