From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.google_resumable_media: 1.1.0 -> 1.2.0
Date: Tue, 15 Dec 2020 03:53:29 +0000
Message-ID: <106942.patch.acd7bc1fbcda@nixpkgs.nixlore.dev>
In-Reply-To: <106942@nixpkgs.nixlore.dev>
References: <106942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106942/commits/acd7bc1fbcda6514ef8172366828ff55c1378dd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google_resumable_media/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google_resumable_media/default.nix b/pkgs/development/python-modules/google_resumable_media/default.nix
index 37bfbfc481ba..15cc3d4f5d21 100644
--- a/pkgs/development/python-modules/google_resumable_media/default.nix
+++ b/pkgs/development/python-modules/google_resumable_media/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage rec {
   pname = "google-resumable-media";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "dcdab13e95bc534d268f87d5293e482cce5bc86dfce6ca0f2e2e89cbb73ef38c";
+    sha256 = "ee98b1921e5bda94867a08c864e55b4763d63887664f49ee1c231988f56b9d43";
   };
 
   checkInputs = [ pytest mock ];
