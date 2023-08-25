From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: 3.9.3 -> 3.9.7
Date: Fri, 25 Aug 2023 15:18:56 +0000
Message-ID: <251389.patch.9c47c84de33b@nixpkgs.nixlore.dev>
In-Reply-To: <251389@nixpkgs.nixlore.dev>
References: <251389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251389/commits/9c47c84de33b49e450c0df95bac105f8837c6659
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index dc14fdf51ac61..edfd9104fe276 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "afdko";
-  version = "3.9.3";
+  version = "3.9.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-v0fIhf3P5Xjdn5/ryRNj0Q2YHAisMqi5RTmJQabaUO0=";
+    hash = "sha256-iVQGkzmZjbSrv0rfg+p5CciDPID0123Fz6i3GR1lK1s=";
   };
 
   nativeBuildInputs = [
