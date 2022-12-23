From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.yoda: rename lib.optional
Date: Fri, 23 Dec 2022 17:34:51 +0000
Message-ID: <207439.patch.966451750621@nixpkgs.nixlore.dev>
In-Reply-To: <207439@nixpkgs.nixlore.dev>
References: <207439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207439/commits/966451750621f247b702135dfc5e4aaec6856fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/yoda/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
index 8806b0611d13..f1f4a5ed8cbb 100644
--- a/pkgs/development/libraries/physics/yoda/default.nix
+++ b/pkgs/development/libraries/physics/yoda/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ] ++ (with python.pkgs; [
     numpy
     matplotlib
-  ]) ++ lib.optional withRootSupport [
+  ]) ++ lib.optionals withRootSupport [
     root
   ];
 
