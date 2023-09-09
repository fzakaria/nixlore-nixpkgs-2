From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camunda-modeler: fix eval
Date: Sat, 09 Sep 2023 17:40:56 +0000
Message-ID: <254270.patch.6c3d0cbadba5@nixpkgs.nixlore.dev>
In-Reply-To: <254270@nixpkgs.nixlore.dev>
References: <254270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254270/commits/6c3d0cbadba5c9bc8ed5fd21984cef8a14f1b310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry!!!!
---
 pkgs/applications/misc/camunda-modeler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/camunda-modeler/default.nix b/pkgs/applications/misc/camunda-modeler/default.nix
index 634e62e9eced..e42f022df7f2 100644
--- a/pkgs/applications/misc/camunda-modeler/default.nix
+++ b/pkgs/applications/misc/camunda-modeler/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , fetchurl
 , electron
