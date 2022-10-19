From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.yfinance: 0.1.77 -> 0.1.84
Date: Wed, 19 Oct 2022 03:39:45 +0000
Message-ID: <196690.patch.a51791cf2f24@nixpkgs.nixlore.dev>
In-Reply-To: <196690@nixpkgs.nixlore.dev>
References: <196690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196690/commits/a51791cf2f24ce403d1a260120d70d0998f357f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 1a5e718d451b..edb9bd4afa17 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "yfinance";
-  version = "0.1.77";
+  version = "0.1.84";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "ranaroussi";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-gg9wX3WWacS5BmbR1wgdicFxhPN5b45KH0+obWmJ65g=";
+    hash = "sha256-oa+vbaDYnk3ogRF8z3Ev1u2XNe6prf/54HSndigf1pQ=";
   };
 
   propagatedBuildInputs = [
