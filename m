From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.getmac: 0.8.3 -> 0.9.1
Date: Sun, 29 Jan 2023 22:41:38 +0000
Message-ID: <213462.patch.e81afd887eff@nixpkgs.nixlore.dev>
In-Reply-To: <213462@nixpkgs.nixlore.dev>
References: <213462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213462/commits/e81afd887eff1be3648ed051ceced90792728ed7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/getmac/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 96f540088dc6..ecc9760ae36e 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "getmac";
-  version = "0.8.3";
+  version = "0.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "GhostofGoes";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-X4uuYisyobCxhoywaSXBZjVxrPAbBiZrWUJAi2/P5mw=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-U04mtg7DCC78X5Fd0wGaHrf8XkUpDLi4+ctKCyR4dKg=";
   };
 
   nativeCheckInputs = [
