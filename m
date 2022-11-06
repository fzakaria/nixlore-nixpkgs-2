From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] change metacopy source back to gwkkwg
Date: Sun, 06 Nov 2022 13:11:50 +0000
Message-ID: <199851.patch.2ea954e50ad2@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/2ea954e50ad2e3cf778018ed073abda175e201fd
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/gwkkwg/metacopy/issues/1
---
 pkgs/development/lisp-modules-lite/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index 7f8c5d74bc74..a46f4d738476 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -2132,11 +2132,11 @@ in
 
   metacopy = callPackage (self: with self; lispDerivation {
     src = pkgs.fetchFromGitHub {
-      owner = "hraban";
-      repo = "metacopy";
       name = "metacopy-src";
-      rev = "c9b530a6b87e8fa2ad979d7f5152e956245216ed";
-      sha256 = "K7r1fY8bSc8qsqOZBsjD1qHQ57GlhsvLBo8ady81nAE=";
+      owner = "gwkkwg";
+      repo = "metacopy";
+      rev = "03a9cd58938b7aa6de7c9f2527614a1403cbb205";
+      sha256 = "L3I3fbQO8St9exILm5PxNXSTuDajzJ93h0wYg2M/bWY=";
     };
     lispSystem = "metacopy";
     lispDependencies = [ moptilities ];
