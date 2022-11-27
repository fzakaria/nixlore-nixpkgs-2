From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] libfreefare: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:03 +0000
Message-ID: <203342.patch.44ee8bbdb0e1@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/44ee8bbdb0e14997be315de4cb0b698f75cb7907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfreefare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfreefare/default.nix b/pkgs/development/libraries/libfreefare/default.nix
index 5dd007f59754..16827b26645d 100644
--- a/pkgs/development/libraries/libfreefare/default.nix
+++ b/pkgs/development/libraries/libfreefare/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, libnfc, openssl
-, libobjc ? null
+, libobjc
 , IOKit, Security
 }:
 
