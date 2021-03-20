From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: re-add pkgconfig input, it's not duplicated
Date: Sat, 20 Mar 2021 09:34:04 +0000
Message-ID: <117017.patch.c0b869f19ffd@nixpkgs.nixlore.dev>
In-Reply-To: <117017@nixpkgs.nixlore.dev>
References: <117017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117017/commits/c0b869f19ffdd947c3a6ee46d53b91f2be59ac9d
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sagelib.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
index 822cb0a2bd5b..245ddcedeee0 100644
--- a/pkgs/applications/science/math/sage/sagelib.nix
+++ b/pkgs/applications/science/math/sage/sagelib.nix
@@ -32,6 +32,7 @@
 , ntl
 , numpy
 , pari
+, pkgconfig # the python module, not the pkg-config alias
 , pkg-config
 , planarity
 , ppl
@@ -85,6 +86,7 @@ buildPythonPackage rec {
     cypari2
     jinja2
     numpy
+    pkgconfig
     boost
     arb
     brial
