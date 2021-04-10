From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! Add pyramid_tm
Date: Sat, 10 Apr 2021 10:42:29 +0000
Message-ID: <119007.patch.3f0e94a14648@nixpkgs.nixlore.dev>
In-Reply-To: <119007@nixpkgs.nixlore.dev>
References: <119007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119007/commits/3f0e94a14648b0a2d98126f79eefd34e4b36c82c
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid_tm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyramid_tm/default.nix b/pkgs/development/python-modules/pyramid_tm/default.nix
index d7cf49b18196..8d263dfec0e0 100644
--- a/pkgs/development/python-modules/pyramid_tm/default.nix
+++ b/pkgs/development/python-modules/pyramid_tm/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "pyramid_chameleon";
+  pname = "pyramid_tm";
   version = "2.4";
 
   src = fetchPypi {
