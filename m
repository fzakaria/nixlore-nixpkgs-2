From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: 1.5.5 -> 1.5.6
Date: Fri, 10 Dec 2021 16:19:37 +0000
Message-ID: <150087.patch.6aedbc45372f@nixpkgs.nixlore.dev>
In-Reply-To: <150087@nixpkgs.nixlore.dev>
References: <150087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150087/commits/6aedbc45372f43125c22d948607ba559bae8510b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2021-44228: https://github.com/apache/logging-log4j2/pull/608
(cherry picked from commit 819b6d1c0e37575c40e4ff8c46d2f5ba7478d7ac)
---
 pkgs/development/tools/build-managers/sbt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index ec479c138953..eeb7fe56a79f 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sbt";
-  version = "1.5.5";
+  version = "1.5.6";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${version}/sbt-${version}.tgz";
-    sha256 = "1jdknan2gckkfl79pzshgb4009xn2y3nlp0ws1xd47n9yl6dbz60";
+    sha256 = "sha256-PC0ndJkv4nNIdZMCtZhi3XRp/dRlXXx1yHvK8bAwIGg=";
   };
 
   postPatch = ''
