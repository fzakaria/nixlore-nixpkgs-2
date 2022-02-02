From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywlroots: 0.15.4 -> 0.15.6
Date: Wed, 02 Feb 2022 17:04:12 +0000
Message-ID: <157866.patch.6e0101366f96@nixpkgs.nixlore.dev>
In-Reply-To: <157866@nixpkgs.nixlore.dev>
References: <157866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157866/commits/6e0101366f96abd233cc6d9fbaa64014d6220458
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index ebe0825a360d..1b38517cde61 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -18,11 +18,11 @@
 
 buildPythonPackage rec {
   pname = "pywlroots";
-  version = "0.15.4";
+  version = "0.15.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "Cyj3B9uK1RoIuStCO+z9/bq7RjTPdjTqVhfc+tCRofo=";
+    sha256 = "vOdmwsMyDzz1kbA7+W2irax/1SFSNYTrRCQjfW7Npzk=";
   };
 
   # The XWayland detection uses some hard-coded FHS paths. Since we
