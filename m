From: "Milo" <50248166+Milo123459@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/web/bun/default.nix
Date: Wed, 21 Sep 2022 15:16:57 +0000
Message-ID: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
In-Reply-To: <192265@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265/commits/0a08b8a83e5ced652bc16c2fbed4736f73da6cfc
X-GitHub-Login: Milo123459
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/development/web/bun/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 1954b5d808f7..f91d00f6a6fd 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -1,4 +1,15 @@
-{ stdenvNoCC, callPackage, fetchurl, autoPatchelfHook, unzip, openssl, lib, writeShellScript, curl, jq, common-updater-scripts }:
+{ lib
+, stdenvNoCC
+, callPackage
+, fetchurl
+, autoPatchelfHook
+, unzip
+, openssl
+, writeShellScript
+, curl
+, jq
+, common-updater-scripts
+}:
 
 stdenvNoCC.mkDerivation rec {
   version = "0.1.13";
