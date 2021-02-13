From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.langcodes: 2.1.0 -> 3.0.0
Date: Sat, 13 Feb 2021 21:01:38 +0000
Message-ID: <113038.patch.41c9ff229048@nixpkgs.nixlore.dev>
In-Reply-To: <113038@nixpkgs.nixlore.dev>
References: <113038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113038/commits/41c9ff229048cfddd59a92c1a090e1943bc398b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langcodes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langcodes/default.nix b/pkgs/development/python-modules/langcodes/default.nix
index f9d90e42686b..7159d1c33185 100644
--- a/pkgs/development/python-modules/langcodes/default.nix
+++ b/pkgs/development/python-modules/langcodes/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "langcodes";
-  version = "2.1.0";
+  version = "3.0.0";
   disabled = pythonOlder "3.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "75bcaca8825e1a321965b136815dee53083c63314975e024ad0ccff8545e681f";
+    sha256 = "e079053da0570b5a4124476065a589d14bf2ad4f376c6d84fd608e46070e45e5";
   };
 
   propagatedBuildInputs = [ marisa-trie ];
