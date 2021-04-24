From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] remove cMake dependency
Date: Sat, 24 Apr 2021 10:39:43 +0000
Message-ID: <120512.patch.a5ff7eed5477@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/a5ff7eed54774cd8734d8964ca865be9025d6000
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
index 66cfd2696e09..25cae35dd2c5 100644
--- a/pkgs/development/libraries/libutp/default.nix
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, cmake
 }:
 
 stdenv.mkDerivation rec {
