From: "Laurent CaniBot" <laurent@marigold.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ligo: 0.69.0 -> 0.70.1
Date: Tue, 25 Jul 2023 15:29:08 +0000
Message-ID: <245404.patch.9fb60a841ac2@nixpkgs.nixlore.dev>
In-Reply-To: <245404@nixpkgs.nixlore.dev>
References: <245404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245404/commits/9fb60a841ac287d3ccc6e9139621ba4326998f8b
X-GitHub-Login: Marigold-infrabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 05fea9caddbb..29e6be667162 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -15,12 +15,12 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.69.0";
+  version = "0.70.1";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-Swt4uihsAtHVMkc0DxATwB8FvgxwtSJTN3E5cBtyXf8=";
+    sha256 = "sha256-jUSUrn5ySGf0pz1i2JIQ3j+Uu6GFMiUbRchO/WDV72c=";
     fetchSubmodules = true;
   };
 
