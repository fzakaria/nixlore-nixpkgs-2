From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.portpicker: fix build
Date: Thu, 17 Jun 2021 00:57:45 +0000
Message-ID: <127151.patch.c5adeef791c1@nixpkgs.nixlore.dev>
In-Reply-To: <127151@nixpkgs.nixlore.dev>
References: <127151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127151/commits/c5adeef791c1c50730a5809a7d5cde1c4f91875a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/portpicker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/portpicker/default.nix b/pkgs/development/python-modules/portpicker/default.nix
index ff2e925ded3f..90ed4b34b707 100644
--- a/pkgs/development/python-modules/portpicker/default.nix
+++ b/pkgs/development/python-modules/portpicker/default.nix
@@ -6,6 +6,7 @@
 buildPythonPackage rec {
   pname = "portpicker";
   version = "1.4.0";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
