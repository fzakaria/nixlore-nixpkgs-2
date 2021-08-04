From: "Roberto Di Remigio" <roberto.diremigio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-file-browser: 1.1.1 -> 1.2.0
Date: Wed, 04 Aug 2021 08:01:19 +0000
Message-ID: <132631.patch.b6b3dd5bfe89@nixpkgs.nixlore.dev>
In-Reply-To: <132631@nixpkgs.nixlore.dev>
References: <132631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132631/commits/b6b3dd5bfe89d77ba6b0e395d531a78705ebfa32
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-file-browser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi-file-browser/default.nix b/pkgs/applications/misc/rofi-file-browser/default.nix
index 0f9067a7e39d..3de8a94b6264 100644
--- a/pkgs/applications/misc/rofi-file-browser/default.nix
+++ b/pkgs/applications/misc/rofi-file-browser/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rofi-file-browser-extended";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "marvinkreis";
     repo = pname;
     rev = version;
-    sha256 = "10wk5sif3bmvsgyk2gdy0qhpv1b37zgzf89n3h0yh7pg195fi2gn";
+    sha256 = "1grcal8ga4gpaj3p1dvx4zmqai93jjz2izpj91lxwj0dbz1gmbdm";
     fetchSubmodules = true;
   };
 
