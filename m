From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.14.0 -> 2.15.0
Date: Sun, 19 Mar 2023 02:36:24 +0000
Message-ID: <221944.patch.533a8bb1ca28@nixpkgs.nixlore.dev>
In-Reply-To: <221944@nixpkgs.nixlore.dev>
References: <221944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221944/commits/533a8bb1ca28a4efc0ddb95b82fb40b9bce88083
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index c47062fdfc41..ba6f43156fa7 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -10,15 +10,15 @@
 }:
 
 let
-  openShiftVersion = "4.12.1";
-  okdVersion = "4.11.0-0.okd-2022-11-05-030711";
+  openShiftVersion = "4.12.5";
+  okdVersion = "4.12.0-0.okd-2023-02-18-033438";
   podmanVersion = "4.3.1";
   writeKey = "cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
 in
 buildGoModule rec {
-  version = "2.14.0";
+  version = "2.15.0";
   pname = "crc";
-  gitCommit = "868d96cd4f73dad72df54475c52c65f9741dc240";
+  gitCommit = "72256c3cb00ac01519b26658dd5cfb0dd09b37a1";
   modRoot = "cmd/crc";
 
   src = fetchFromGitHub {
