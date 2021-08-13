From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-cloud-language: 2.1.0 -> 2.2.2
Date: Fri, 13 Aug 2021 21:59:39 +0000
Message-ID: <133830.patch.a0367f8ae24a@nixpkgs.nixlore.dev>
In-Reply-To: <133830@nixpkgs.nixlore.dev>
References: <133830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133830/commits/a0367f8ae24a0edc8714ac6881c2d27bada05607
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-language/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-language/default.nix b/pkgs/development/python-modules/google-cloud-language/default.nix
index b6414355a19d..269fe0fa2a3c 100644
--- a/pkgs/development/python-modules/google-cloud-language/default.nix
+++ b/pkgs/development/python-modules/google-cloud-language/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-language";
-  version = "2.1.0";
+  version = "2.2.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "63ca2d772e16e4440858848e8c3298859b931b1652f663683fb5d7413b7c9a1b";
+    sha256 = "5fc961fbdd07cb292dc6026245a88917d1312879a08957108980e8b60dc0a9a4";
   };
 
   propagatedBuildInputs = [ google-api-core libcst proto-plus ];
