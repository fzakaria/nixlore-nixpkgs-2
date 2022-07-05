From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.rflink: 0.0.62 -> 0.0.63
Date: Tue, 05 Jul 2022 14:00:56 +0000
Message-ID: <180242.patch.de6b7ec9a8bf@nixpkgs.nixlore.dev>
In-Reply-To: <180242@nixpkgs.nixlore.dev>
References: <180242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180242/commits/de6b7ec9a8bf006f1e8774b84b8cfeddbdc0cf44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rflink/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rflink/default.nix b/pkgs/development/python-modules/rflink/default.nix
index fa6f44ef616e..f966b7ccba9b 100644
--- a/pkgs/development/python-modules/rflink/default.nix
+++ b/pkgs/development/python-modules/rflink/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "rflink";
-  version = "0.0.62";
+  version = "0.0.63";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aequitas";
     repo = "python-rflink";
-    rev = version;
-    sha256 = "sha256-dEzkYE8xtUzvdsnPaSiQR8960WLOEcr/QhwDiQlobcs=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-BNKcXtsBB90KQe4HXmfJ7H3yepk1dEkozSEy5v8KSAA=";
   };
 
   propagatedBuildInputs = [
