From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.webauthn: 1.5.2 -> 1.6.0
Date: Thu, 14 Jul 2022 16:53:10 +0000
Message-ID: <181494.patch.dc13aaf0782e@nixpkgs.nixlore.dev>
In-Reply-To: <181494@nixpkgs.nixlore.dev>
References: <181494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181494/commits/dc13aaf0782e8b62f4943da92d907217fed50717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webauthn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
index 757d59173851..8b551f1c66a0 100644
--- a/pkgs/development/python-modules/webauthn/default.nix
+++ b/pkgs/development/python-modules/webauthn/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "webauthn";
-  version = "1.5.2";
+  version = "1.6.0";
   disabled = pythonOlder "3";
 
   src = fetchFromGitHub {
     owner = "duo-labs";
     repo = "py_webauthn";
-    rev = "v${version}";
-    sha256 = "sha256-sjl65vx1VthVX6ED3lXXAcn2D5WzzGAINKBjCc10rcs=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-Ts0zKnQg1EaBNB9xQmzOpEVwDSFwHNjIhEP1jTwEOFI=";
   };
 
   propagatedBuildInputs = [
