From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 21 Sep 2022 01:40:10 +0000
Message-ID: <192163.patch.f224b8a25133@nixpkgs.nixlore.dev>
In-Reply-To: <192163@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163/commits/f224b8a251338037bb31e8f62d493b398d1a1f7c
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lapce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index c67abdda98f5..c9af2f89627f 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , rustPlatform
 , cmake
 , pkg-config
@@ -21,6 +20,7 @@
 , wrapGAppsHook
 , gobject-introspection
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "lapce";
   version = "unstable-2022-09-21";
