From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pex: 2.1.62 -> 2.1.65
Date: Fri, 11 Feb 2022 02:36:39 +0000
Message-ID: <159117.patch.bd602b07d7ae@nixpkgs.nixlore.dev>
In-Reply-To: <159117@nixpkgs.nixlore.dev>
References: <159117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159117/commits/bd602b07d7aec888282140992793fc55e48d22d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index bb275b0e0e14..7c94302c9489 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "pex";
-  version = "2.1.62";
+  version = "2.1.65";
   format = "flit";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b69743e72c879b2d145560fc0a52ff57e7db6e7ca657c3db50e5845e46294783";
+    sha256 = "sha256-1LCTfspM/wdgDntJnjYh9nMHwIyrx4dJ64AXdSk2kl0=";
   };
 
   nativeBuildInputs = [
