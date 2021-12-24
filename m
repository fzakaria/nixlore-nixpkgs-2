From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.pywilight: 0.0.70 -> 0.0.73
Date: Fri, 24 Dec 2021 15:51:05 +0000
Message-ID: <152017.patch.fbda235f846a@nixpkgs.nixlore.dev>
In-Reply-To: <152017@nixpkgs.nixlore.dev>
References: <152017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152017/commits/fbda235f846aac748fbba5e12f3ebf83eff6cbd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywilight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywilight/default.nix b/pkgs/development/python-modules/pywilight/default.nix
index 425cba61ce3f..82dd6797cdb4 100644
--- a/pkgs/development/python-modules/pywilight/default.nix
+++ b/pkgs/development/python-modules/pywilight/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "pywilight";
-  version = "0.0.70";
+  version = "0.0.73";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-PLahGx75oEp4NIZB9PVRdA3cLBxhQsHTsnquy7WSEC8=";
+    sha256 = "f0063301e3cba828b3fc437a7094a11a7ac84a28c1a451c053fbb7e797f92236";
   };
 
   propagatedBuildInputs = [
