From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xknx: 0.18.10 -> 0.18.11
Date: Thu, 14 Oct 2021 14:39:20 +0000
Message-ID: <141640.patch.468686a1b331@nixpkgs.nixlore.dev>
In-Reply-To: <141640@nixpkgs.nixlore.dev>
References: <141640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141640/commits/468686a1b3310bcfbc7a869f8186b9067a5210f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xknx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 5d3f306126ba..e6e218dec43e 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "xknx";
-  version = "0.18.10";
+  version = "0.18.11";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = pname;
     rev = version;
-    sha256 = "sha256-G3ZxKGvupRezhvTYJH8QoGeO3RUeaIhUXTjcPEh3s/0=";
+    sha256 = "sha256-YXce+RQEAreKRC7AAUVba0k4/Bzst1QUzmbOrhTiFvY=";
   };
 
   propagatedBuildInputs = [
