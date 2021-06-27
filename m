From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomodernforms: 0.1.7 -> 0.1.8
Date: Sun, 27 Jun 2021 14:58:18 +0000
Message-ID: <128322.patch.e1dc1d6c3344@nixpkgs.nixlore.dev>
In-Reply-To: <128322@nixpkgs.nixlore.dev>
References: <128322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128322/commits/e1dc1d6c33441f933c2094d949c613aaf108a603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wonderslug/aiomodernforms/releases/tag/v0.1.8
---
 .../python-modules/aiomodernforms/default.nix            | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 0f7c954eafa1..ef3f86ad331d 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -11,20 +11,15 @@
 
 buildPythonPackage rec {
   pname = "aiomodernforms";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "wonderslug";
     repo = "aiomodernforms";
     rev = "v${version}";
-    sha256 = "1yrs5q4ggasbjn6z8x04yamn2wra702i09iqyzj9aqq31bc9jnd1";
+    sha256 = "sha256-Vx51WBjjNPIfLlwMnAuwHnGNljhnjKkU0tWB9M9rjsw=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "packaging" ""
-  '';
-
   propagatedBuildInputs = [
     aiohttp
     backoff
