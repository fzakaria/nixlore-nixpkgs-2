From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.arcam-fmj: 0.12.0 -> 1.0.0
Date: Mon, 21 Nov 2022 02:06:30 +0000
Message-ID: <202125.patch.6c12791ca366@nixpkgs.nixlore.dev>
In-Reply-To: <202125@nixpkgs.nixlore.dev>
References: <202125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202125/commits/6c12791ca3660f6b5ae2ae1256c9d8a972f7bdc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elupus/arcam_fmj/releases/tag/1.0.0
---
 pkgs/development/python-modules/arcam-fmj/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index a1f4892a245f..0be68a50ec99 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -12,15 +12,17 @@
 
 buildPythonPackage rec {
   pname = "arcam-fmj";
-  version = "0.12.0";
+  version = "1.0.0";
 
   disabled = pythonOlder "3.8";
 
+  format = "setuptools";
+
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     rev = version;
-    sha256 = "sha256-YkoABsOLEl1gSCRgZr0lLZGzicr3N5KRNLDjfuQhy2U=";
+    hash = "sha256-MtxUBKv8YgQO817U0u/SqPZQsL0nIXvfdtR+1wlF8DU=";
   };
 
   propagatedBuildInputs = [
