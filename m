From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pygti: 0.9.3 -> 0.9.4
Date: Mon, 01 May 2023 02:30:16 +0000
Message-ID: <229214.patch.2e63d92efdda@nixpkgs.nixlore.dev>
In-Reply-To: <229214@nixpkgs.nixlore.dev>
References: <229214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229214/commits/2e63d92efdda0a8938d18ef54464e8b03390a99d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vigonotion/pygti/compare/refs/tags/v0.9.3...v0.9.4

Changelog: https://github.com/vigonotion/pygti/releases/tag/v0.9.4
---
 pkgs/development/python-modules/pygti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygti/default.nix b/pkgs/development/python-modules/pygti/default.nix
index 5493a243adab..0e0672cb0939 100644
--- a/pkgs/development/python-modules/pygti/default.nix
+++ b/pkgs/development/python-modules/pygti/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pygti";
-  version = "0.9.3";
+  version = "0.9.4";
 
   disabled = pythonOlder "3.6";
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "vigonotion";
     repo = "pygti";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5Pc6gAI3xICS+f7tYwC9OVOAHJSW8AGPOvPYs0/6/iI=";
+    hash = "sha256-2T4Yw4XEOkv+IWyB4Xa2dPu929VH0tLeUjQ5S8EVXz0=";
   };
 
   nativeBuildInputs = [
