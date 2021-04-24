From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/development/libraries/libutp/default.nix
Date: Sat, 24 Apr 2021 10:39:39 +0000
Message-ID: <120512.patch.8149382c7c27@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/8149382c7c27db4300c6737450af64232aed9c50
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
index 83ed3d9baf2d..d9bad19b5712 100644
--- a/pkgs/development/libraries/libutp/default.nix
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -1,7 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, cmake}:
+, cmake
+}:
 
 stdenv.mkDerivation rec {
   pname = "libutp";
