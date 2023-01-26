From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.notify-py: 0.3.39 -> 0.3.41
Date: Thu, 26 Jan 2023 03:18:51 +0000
Message-ID: <212701.patch.6e654697c835@nixpkgs.nixlore.dev>
In-Reply-To: <212701@nixpkgs.nixlore.dev>
References: <212701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212701/commits/6e654697c835c1b025c36e5b3e53717f1d8ced13
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ms7m/notify-py/compare/refs/tags/v0.3.39...v0.3.41

Changelog: https://github.com/ms7m/notify-py/releases/tag/v0.3.41
---
 pkgs/development/python-modules/notify-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index d2d21ab09b6e..eae3da73668a 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "notify-py";
-  version = "0.3.39";
+  version = "0.3.41";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "ms7m";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-QIK5MCCOsD8SStoh7TRw+l9k28SjChwV2J/T7gMKnAs=";
+    hash = "sha256-HUeeg418Mfuht+XMSuWpmCxQ1ASoieaGTQxcQxeGTe4=";
   };
 
   patches = lib.optionals stdenv.isLinux [
