From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python310Packages.owslib: normalize pname
Date: Tue, 21 Feb 2023 12:41:49 +0000
Message-ID: <217498.patch.4a82e0184428@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/4a82e0184428652505c95fce9f13b6d88a97aefd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 9ad4632b2a22..d3ddcb6afeed 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -10,7 +10,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "OWSLib";
+  pname = "owslib";
   version = "0.28.0";
 
   src = fetchPypi {
