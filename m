From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.msal: 1.3.0 -> 1.4.1
Date: Mon, 06 Jul 2020 10:47:37 +0000
Message-ID: <92445.patch.9a7f64899adf@nixpkgs.nixlore.dev>
In-Reply-To: <92445@nixpkgs.nixlore.dev>
References: <92445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92445/commits/9a7f64899adf94797443ef8a9e3b7a057d4a667e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msal/default.nix b/pkgs/development/python-modules/msal/default.nix
index e07be20b2642..aa27001f22a8 100644
--- a/pkgs/development/python-modules/msal/default.nix
+++ b/pkgs/development/python-modules/msal/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "msal";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5442a3a9d006506e653d3c4daff40538bdf067bf07b6b73b32d1b231d5e77a92";
+    sha256 = "18n1cl075gkds3j0qkwavlyvdda6hvcvc82ya134ym5rkcllxrvq";
   };
 
   propagatedBuildInputs = [
