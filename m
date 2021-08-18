From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.falcon: 2.0.0 -> 3.0.1
Date: Wed, 18 Aug 2021 09:35:02 +0000
Message-ID: <134628.patch.f7d77f85fd2c@nixpkgs.nixlore.dev>
In-Reply-To: <134628@nixpkgs.nixlore.dev>
References: <134628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134628/commits/f7d77f85fd2c114ebfb56a75f41b662b0c9cda77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/falcon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index eb6cbfa242e1..89a09a9fd3e2 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "falcon";
-  version = "2.0.0";
+  version = "3.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "eea593cf466b9c126ce667f6d30503624ef24459f118c75594a69353b6c3d5fc";
+    sha256 = "c41d84db325881a870e8b7129d5ecfd972fa4323cf77b7119a1d2a21966ee681";
   };
 
   checkInputs = [coverage ddt nose pyyaml requests testtools];
