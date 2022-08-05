From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.num2words: 0.5.10 -> 0.5.11
Date: Fri, 05 Aug 2022 09:58:25 +0000
Message-ID: <185217.patch.07af4e3ecee7@nixpkgs.nixlore.dev>
In-Reply-To: <185217@nixpkgs.nixlore.dev>
References: <185217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185217/commits/07af4e3ecee764287a2329d09ab82b77ed70bee2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/num2words/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/num2words/default.nix b/pkgs/development/python-modules/num2words/default.nix
index bce4c0426e40..8679da592cb6 100644
--- a/pkgs/development/python-modules/num2words/default.nix
+++ b/pkgs/development/python-modules/num2words/default.nix
@@ -7,12 +7,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.5.10";
+  version = "0.5.11";
   pname = "num2words";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0myc27k087rhgpwn1a1dffzl32rwz6ngdbf3rm2i0zlgcxh4zk9p";
+    sha256 = "sha256-bGhOIiDYrbNhLSyAepdyzDJplj+81395ebaJp39gQ9Q=";
   };
 
   propagatedBuildInputs = [ docopt ];
