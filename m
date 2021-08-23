From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-embed: nixpkgs-fmt
Date: Mon, 23 Aug 2021 12:52:15 +0000
Message-ID: <135445.patch.7401e26b9883@nixpkgs.nixlore.dev>
In-Reply-To: <135445@nixpkgs.nixlore.dev>
References: <135445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135445/commits/7401e26b98837860bc481aa4c516693bf9286a0c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-embed/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-embed/default.nix b/pkgs/development/tools/rust/cargo-embed/default.nix
index 72c67c55e4d9..8319da1ef268 100644
--- a/pkgs/development/tools/rust/cargo-embed/default.nix
+++ b/pkgs/development/tools/rust/cargo-embed/default.nix
@@ -1,6 +1,11 @@
 { lib
-, rustPlatform, fetchFromGitHub
-, libusb1, libftdi1, pkg-config, rustfmt }:
+, rustPlatform
+, fetchFromGitHub
+, libusb1
+, libftdi1
+, pkg-config
+, rustfmt
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-embed";
