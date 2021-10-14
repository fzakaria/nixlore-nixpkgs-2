From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xknx: 0.18.9 -> 0.18.10
Date: Thu, 14 Oct 2021 14:39:19 +0000
Message-ID: <141640.patch.02d565148473@nixpkgs.nixlore.dev>
In-Reply-To: <141640@nixpkgs.nixlore.dev>
References: <141640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141640/commits/02d565148473b25cc80f5ea2c10069a8c1f7353d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xknx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 336d39e3c956..5d3f306126ba 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "xknx";
-  version = "0.18.9";
+  version = "0.18.10";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = pname;
     rev = version;
-    sha256 = "1dw1dqhd790wsa6v7bpcv921zf1y544ry7drwcfdcmprsm7hs42j";
+    sha256 = "sha256-G3ZxKGvupRezhvTYJH8QoGeO3RUeaIhUXTjcPEh3s/0=";
   };
 
   propagatedBuildInputs = [
