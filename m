From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celeste: 0.4.6 -> 0.5.2
Date: Tue, 28 Mar 2023 19:28:25 +0000
Message-ID: <223622.patch.3f8c29959ed2@nixpkgs.nixlore.dev>
In-Reply-To: <223622@nixpkgs.nixlore.dev>
References: <223622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223622/commits/3f8c29959ed2724a4781de30d146e8b7a807a847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hwittenborn/celeste/compare/v0.4.6...v0.5.2

Changelog: https://github.com/hwittenborn/celeste/blob/v0.5.2/CHANGELOG.md
---
 pkgs/applications/networking/sync/celeste/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
index 701172cbd28b..0e0b36263831 100644
--- a/pkgs/applications/networking/sync/celeste/default.nix
+++ b/pkgs/applications/networking/sync/celeste/default.nix
@@ -29,16 +29,16 @@ let
   };
 in rustPlatform.buildRustPackage rec {
   pname = "celeste";
-  version = "0.4.6";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "hwittenborn";
     repo = "celeste";
     rev = "v${version}";
-    hash = "sha256-VEyQlycpqsGKqtV/QvqBfVHqQhl/H6HsWPRDBtQO3qM=";
+    hash = "sha256-pFtyfKGPlwum/twGXi/e82BjINy6/MMvvmVfrwWHTQg=";
   };
 
-  cargoHash = "sha256-fqt0XklJJAXi2jO7eo0tIwRo2Y3oM56qYwoaelKY8iU=";
+  cargoHash = "sha256-wcgu4KApkn68Tpk3PQ9Tkxif++/8CmS4f8AOOpCA/X8=";
 
   patches = [
     (substituteAll {
