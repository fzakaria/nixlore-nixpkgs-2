From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/ocl-icd/default.nix
Date: Sat, 11 Sep 2021 03:01:08 +0000
Message-ID: <137342.patch.9a8a35786a13@nixpkgs.nixlore.dev>
In-Reply-To: <137342@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342/commits/9a8a35786a13a449e2bd56bb4aa051c522da4cd7
X-GitHub-Login: elliot-u410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ocl-icd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index ad744f9efaa7..7dbcecab0c86 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -6,6 +6,7 @@
 , addOpenGLRunpath
 , autoreconfHook
 }:
+
 stdenv.mkDerivation rec {
   pname = "ocl-icd";
   version = "2.3.1";
