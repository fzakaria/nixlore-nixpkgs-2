From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 2022-10-25 -> 2023-04-02
Date: Mon, 03 Apr 2023 13:01:06 +0000
Message-ID: <224476.patch.a397c5c1bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <224476@nixpkgs.nixlore.dev>
References: <224476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224476/commits/a397c5c1bfb81c11d0095fe142b0bd63e1fd95dd
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes breakage caused by fcitx4 removal:
https://github.com/nix-community/home-manager/issues/3814
---
 pkgs/tools/package-management/home-manager/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 95d7613436f6..b9857d8a070c 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -6,13 +6,13 @@
 stdenv.mkDerivation rec {
 
   pname = "home-manager";
-  version = "2022-10-25";
+  version = "2023-04-02";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "home-manager";
-    rev = "7dc4e4ebd71280842b4d30975439980baaac9db8";
-    sha256 = "sha256-kINnLxC0KFalUk4tVO/H5hUU7FVAOYYcUSWrsBpnl+I=";
+    rev = "ddd8866c0306c48f465e7f48432e6f1ecd1da7f8";
+    sha256 = "sha256-+8FUmS4GbDMynQErZGXKg+wU76rq6mI5fprxFXFWKSM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
