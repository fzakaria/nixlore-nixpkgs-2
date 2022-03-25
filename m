From: "Daniel Beckwith" <djbsnx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove unused module arg
Date: Fri, 25 Mar 2022 00:57:48 +0000
Message-ID: <165718.patch.988948a8a947@nixpkgs.nixlore.dev>
In-Reply-To: <165718@nixpkgs.nixlore.dev>
References: <165718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165718/commits/988948a8a947fe3d7db845836fdf2947cd3e1547
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bootimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/rust/bootimage/default.nix b/pkgs/development/tools/rust/bootimage/default.nix
index 196da4ade59f..1014b5f03e08 100644
--- a/pkgs/development/tools/rust/bootimage/default.nix
+++ b/pkgs/development/tools/rust/bootimage/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, libiconv
 }:
 
 rustPlatform.buildRustPackage rec {
