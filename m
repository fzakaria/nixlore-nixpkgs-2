From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rectangle-packer: 2.0.5 -> 2.3.0
Date: Tue, 17 Feb 2026 22:48:57 +0000
Message-ID: <491537.patch.8a08ddceefeb@nixpkgs.nixlore.dev>
In-Reply-To: <491537@nixpkgs.nixlore.dev>
References: <491537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491537/commits/8a08ddceefeb69d5c47e9cee3bb81c294e96df79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rectangle-packer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
index b6eddacd9184..3774da475ecb 100644
--- a/pkgs/development/python-modules/rectangle-packer/default.nix
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "rectangle-packer";
-  version = "2.0.5";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Penlect";
     repo = "rectangle-packer";
     rev = version;
-    hash = "sha256-BHFy88yrcfDRalvrzwUHseSKmQXIM70ginnd+W6LVLY=";
+    hash = "sha256-ss753U/W1cNLFW1cU3RApJUcujvdF47Xs6/OInDl35I=";
   };
 
   build-system = [
