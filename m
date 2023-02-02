From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.12.0 -> 2.13.1
Date: Thu, 02 Feb 2023 19:39:36 +0000
Message-ID: <214240.patch.ec79be423461@nixpkgs.nixlore.dev>
In-Reply-To: <214240@nixpkgs.nixlore.dev>
References: <214240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214240/commits/ec79be423461470fed95785f850ff373ea7a81c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index ed4e2b0583f8..2c55802c726b 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -10,15 +10,15 @@
 }:
 
 let
-  openShiftVersion = "4.11.18";
+  openShiftVersion = "4.12.0";
   okdVersion = "4.11.0-0.okd-2022-11-05-030711";
-  podmanVersion = "4.2.0";
+  podmanVersion = "4.3.1";
   writeKey = "cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
 in
 buildGoModule rec {
-  version = "2.12.0";
+  version = "2.13.1";
   pname = "crc";
-  gitCommit = "ea98bb41e24ad81a319d0aa6c6e1286bc1334c1b";
+  gitCommit = "b5b864fdd4ed047027f439db96c2658aa194d2bc";
   modRoot = "cmd/crc";
 
   src = fetchFromGitHub {
