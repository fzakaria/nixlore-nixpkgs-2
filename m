From: "Zachinquarantine" <Zachinquarantine@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quorum: 2.5.0 -> 22.7.5
Date: Sun, 15 Jan 2023 17:39:13 +0000
Message-ID: <210955.patch.29ffcffa4be0@nixpkgs.nixlore.dev>
In-Reply-To: <210955@nixpkgs.nixlore.dev>
References: <210955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210955/commits/29ffcffa4be02a5299a580f3d8a59acb282bb208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ConsenSys/quorum/releases/tag/v22.7.5
---
 pkgs/applications/blockchains/quorum/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/quorum/default.nix b/pkgs/applications/blockchains/quorum/default.nix
index 1424ddc9516f..71126eab640a 100644
--- a/pkgs/applications/blockchains/quorum/default.nix
+++ b/pkgs/applications/blockchains/quorum/default.nix
@@ -2,12 +2,12 @@
 
 buildGoPackage rec {
   pname = "quorum";
-  version = "2.5.0";
+  version = "22.7.5";
 
-  goPackagePath = "github.com/jpmorganchase/quorum";
+  goPackagePath = "github.com/consensys/quorum";
 
   src = fetchFromGitHub {
-    owner = "jpmorganchase";
+    owner = "ConsenSys";
     repo = pname;
     rev = "v${version}";
     sha256 = "0xfdaqp9bj5dkw12gy19lxj73zh7w80j051xclsvnd41sfah86ll";
