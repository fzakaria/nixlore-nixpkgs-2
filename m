From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.rpi-gpio2: 0.3.0a3 -> 0.4.0
Date: Sun, 05 Feb 2023 16:06:22 +0000
Message-ID: <214774.patch.e47306199f4d@nixpkgs.nixlore.dev>
In-Reply-To: <214774@nixpkgs.nixlore.dev>
References: <214774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214774/commits/e47306199f4d758c4c7e85da761537710ea17f08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpi-gpio2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rpi-gpio2/default.nix b/pkgs/development/python-modules/rpi-gpio2/default.nix
index aaf958d26922..43f6e0bbb95e 100644
--- a/pkgs/development/python-modules/rpi-gpio2/default.nix
+++ b/pkgs/development/python-modules/rpi-gpio2/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "rpi-gpio2";
-  version = "0.3.0a3";
+  version = "0.4.0";
 
   # PyPi source does not work for some reason
   src = fetchFromGitHub {
     owner = "underground-software";
     repo = "RPi.GPIO2";
-    rev = "v${version}";
-    hash = "sha256-8HQbEnO+4Ppo2Z3HBulbBcSKJF1bNNQYz8k6aUt65oc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CNnej67yTh3C8n4cCA7NW97rlfIDrrlepRNDkv+BUeY=";
   };
 
   propagatedBuildInputs = [
