From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/wizer/default.nix
Date: Mon, 01 Aug 2022 16:21:11 +0000
Message-ID: <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
In-Reply-To: <184597@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597/commits/2dc5ed7cdd7d7ac12c9c06d4ab5839b6392c7d28
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
index 402cef7592cb..f79c96f54518 100644
--- a/pkgs/development/tools/wizer/default.nix
+++ b/pkgs/development/tools/wizer/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchCrate }:
+{ lib, stdenv, rustPlatform, fetchCrate }:
 
 rustPlatform.buildRustPackage rec {
   pname = "wizer";
