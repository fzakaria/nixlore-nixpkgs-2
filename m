From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.pyee: 7.0.4 -> 8.1.0
Date: Sat, 21 Nov 2020 03:28:21 +0000
Message-ID: <104452.patch.a2898453fddf@nixpkgs.nixlore.dev>
In-Reply-To: <104452@nixpkgs.nixlore.dev>
References: <104452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104452/commits/a2898453fddf8c2429ba5d869b47107cd20b867c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyee/default.nix b/pkgs/development/python-modules/pyee/default.nix
index 0b2f4560d354..3c92dee783ad 100644
--- a/pkgs/development/python-modules/pyee/default.nix
+++ b/pkgs/development/python-modules/pyee/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pyee";
-  version = "7.0.4";
+  version = "8.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "105n8jzw8vy6cm8mm5sm86mwyaqqr8zjh8w9xvcb7hp29p0vrihm";
+    sha256 = "92dacc5bd2bdb8f95aa8dd2585d47ca1c4840e2adb95ccf90034d64f725bfd31";
   };
 
   buildInputs = [
