From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.identify: 1.5.14 -> 1.6.1
Date: Sun, 28 Feb 2021 05:48:45 +0000
Message-ID: <114615.patch.196b4ead1d3b@nixpkgs.nixlore.dev>
In-Reply-To: <114615@nixpkgs.nixlore.dev>
References: <114615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114615/commits/196b4ead1d3b064cf3bc94c06ffb790662e1c608
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/identify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
index 110c28ee2f40..7da30166eda0 100644
--- a/pkgs/development/python-modules/identify/default.nix
+++ b/pkgs/development/python-modules/identify/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "identify";
-  version = "1.5.14";
+  version = "1.6.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "de7129142a5c86d75a52b96f394d94d96d497881d2aaf8eafe320cdbe8ac4bcc";
+    sha256 = "7b435803dc79a0f0ce887887a62ad360f3a9e8162ac0db9ee649d5d24085bf30";
   };
 
   pythonImportsCheck = [ "identify" ];
