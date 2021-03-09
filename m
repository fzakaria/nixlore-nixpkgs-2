From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zcash: Remove unused argument
Date: Tue, 09 Mar 2021 00:35:31 +0000
Message-ID: <115463.patch.031bc67a499d@nixpkgs.nixlore.dev>
In-Reply-To: <115463@nixpkgs.nixlore.dev>
References: <115463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115463/commits/031bc67a499d2671401c5db849800ac8c55d7c67
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/zcash/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
index 5e5c334adb65..77601aa3d563 100644
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ b/pkgs/applications/blockchains/zcash/default.nix
@@ -1,6 +1,7 @@
-{ rust, rustPlatform, stdenv, lib, fetchFromGitHub, autoreconfHook, makeWrapper, fetchpatch
-, cargo, pkg-config, bash, curl, coreutils, boost174, db62, hexdump, libsodium, libevent
-, utf8cpp, util-linux, withWallet ? true, withDaemon ? true, withUtils ? true
+{ rust, rustPlatform, stdenv, lib, fetchFromGitHub, autoreconfHook, makeWrapper
+, fetchpatch, cargo, pkg-config, curl, coreutils, boost174, db62, hexdump
+, libsodium, libevent, utf8cpp, util-linux, withWallet ? true, withDaemon ? true
+, withUtils ? true
 }:
 
 rustPlatform.buildRustPackage.override { stdenv = stdenv; } rec {
