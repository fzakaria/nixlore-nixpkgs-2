From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/11]_python3Packages.fvcore:_0.1.5.post20210402_?= =?utf-8?q?=E2=86=92_0.1.5.post20221221?=
Date: Sat, 24 Apr 2021 11:30:49 +0000
Message-ID: <120517.patch.e1fa02ac1e19@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/e1fa02ac1e1985bd4a397310c01e51aabf3bc669
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fvcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
index f61264e4b100..897bd6f931e1 100644
--- a/pkgs/development/python-modules/fvcore/default.nix
+++ b/pkgs/development/python-modules/fvcore/default.nix
@@ -14,11 +14,11 @@
 
 buildPythonPackage rec {
   pname = "fvcore";
-  version = "0.1.5.post20210402";
+  version = "0.1.5.post20221221";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0zrb1dhiqdmjs6s36a2wrk4m4hry34zdy27l7rflwzc2q093rmji";
+    hash = "sha256-8vsLuQVyrmUcEceOIEk+0ZsiQFUKfku7LW3oe90DeGA=";
   };
 
   # There's an actual, proper test failure in here. Might blow up later
