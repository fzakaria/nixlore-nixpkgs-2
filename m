From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate: update goModules usage
Date: Sun, 23 Jul 2023 18:33:31 +0000
Message-ID: <245070.patch.a4cdbf351263@nixpkgs.nixlore.dev>
In-Reply-To: <245070@nixpkgs.nixlore.dev>
References: <245070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245070/commits/a4cdbf35126375f93596f3b2e23c362fc858dca8
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl-impersonate/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
index a753322504bf..59c281575c13 100644
--- a/pkgs/tools/networking/curl-impersonate/default.nix
+++ b/pkgs/tools/networking/curl-impersonate/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , callPackage
 , buildGoModule
 , installShellFiles
@@ -144,7 +143,7 @@ let
         nativeBuildInputs = [ unzip ];
 
         proxyVendor = true;
-      }).go-modules;
+      }).goModules;
     };
 
     meta = with lib; {
