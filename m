From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pyblackbird: 0.5 -> 0.6
Date: Thu, 16 Mar 2023 10:31:24 +0000
Message-ID: <221463.patch.0aeb7451ebae@nixpkgs.nixlore.dev>
In-Reply-To: <221463@nixpkgs.nixlore.dev>
References: <221463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221463/commits/0aeb7451ebaed8c0dc525c3263096304f36df645
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/koolsb/pyblackbird/compare/0.5...0.6
---
 pkgs/development/python-modules/pyblackbird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyblackbird/default.nix b/pkgs/development/python-modules/pyblackbird/default.nix
index fd8f46a968fe..53b33d79a0d8 100644
--- a/pkgs/development/python-modules/pyblackbird/default.nix
+++ b/pkgs/development/python-modules/pyblackbird/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "pyblackbird";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "koolsb";
     repo = pname;
     rev = version;
-    sha256 = "0m1yd1cb3z8011x7nicxpf091bdcwghcphn0l21c65f71rabzg6s";
+    sha256 = "sha256-+ehzrr+RrwFKOOuxBq3+mwnuMPxZFV4QTZG1IRgsbLc=";
   };
 
   propagatedBuildInputs = [
