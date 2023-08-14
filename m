From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.15.0 -> 2.25.0
Date: Mon, 14 Aug 2023 13:24:32 +0000
Message-ID: <249119.patch.a2812d01b6b7@nixpkgs.nixlore.dev>
In-Reply-To: <249119@nixpkgs.nixlore.dev>
References: <249119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249119/commits/a2812d01b6b731a6028a0bd5dd0c8afa00e88564
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index 6f975de875db..b71cc4e12019 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -14,10 +14,9 @@ let
   okdVersion = "4.12.0-0.okd-2023-02-18-033438";
   podmanVersion = "4.3.1";
   writeKey = "cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitHash = "sha256-zk/26cG2Rt3jpbhKgprtq2vx7pIQVi7cPUA90uoQa80=";
 in
 buildGoModule rec {
-  version = "2.15.0";
+  version = "2.25.0";
   pname = "crc";
   gitCommit = "72256c3cb00ac01519b26658dd5cfb0dd09b37a1";
   modRoot = "cmd/crc";
@@ -26,7 +25,7 @@ buildGoModule rec {
     owner = "crc-org";
     repo = "crc";
     rev = "v${version}";
-    hash = gitHash;
+    hash = "sha256-p0pMWdiAaYGDBGFWaKctWlMdKHmkMEz642lhufyGrE8=";
   };
 
   vendorHash = null;
