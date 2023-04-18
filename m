From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.15.0 -> 2.26.0
Date: Tue, 18 Apr 2023 05:50:49 +0000
Message-ID: <226792.patch.ee283b06826b@nixpkgs.nixlore.dev>
In-Reply-To: <226792@nixpkgs.nixlore.dev>
References: <226792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226792/commits/ee283b06826b6bf7555cf1fd83f66253497c0c16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index 6f975de875db..b1740949c9c4 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -10,16 +10,16 @@
 }:
 
 let
-  openShiftVersion = "4.12.5";
-  okdVersion = "4.12.0-0.okd-2023-02-18-033438";
-  podmanVersion = "4.3.1";
+  openShiftVersion = "4.13.9";
+  okdVersion = "4.13.0-0.okd-2023-06-04-080300";
+  podmanVersion = "4.4.4";
   writeKey = "cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitHash = "sha256-zk/26cG2Rt3jpbhKgprtq2vx7pIQVi7cPUA90uoQa80=";
+  gitHash = "sha256-gCXgq2pBX1rCDFXOK3XrvBX5ocB4veHF84sf1+6s4RY=";
 in
 buildGoModule rec {
-  version = "2.15.0";
+  version = "2.26.0";
   pname = "crc";
-  gitCommit = "72256c3cb00ac01519b26658dd5cfb0dd09b37a1";
+  gitCommit = "233df0ee1c05f91d49dbe72dc58a2288ac09f30f";
   modRoot = "cmd/crc";
 
   src = fetchFromGitHub {
