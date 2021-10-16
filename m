From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koka: 2.3.1 -> 2.3.2
Date: Sat, 16 Oct 2021 12:43:55 +0000
Message-ID: <141872.patch.4aa9cdebe529@nixpkgs.nixlore.dev>
In-Reply-To: <141872@nixpkgs.nixlore.dev>
References: <141872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141872/commits/4aa9cdebe52984e2b5159edf12bfb8d414791600
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/koka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
index 26c855e4ddb7..77183a95ab55 100644
--- a/pkgs/development/compilers/koka/default.nix
+++ b/pkgs/development/compilers/koka/default.nix
@@ -4,12 +4,12 @@
 , parsec, process, regex-compat, text, time }:
 
 let
-  version = "2.3.1";
+  version = "2.3.2";
   src = fetchFromGitHub {
     owner = "koka-lang";
     repo = "koka";
     rev = "v${version}";
-    sha256 = "18f4hsqgc6c0cnayabj311n438fjhf217j1kjaysa8w4k4pxl58z";
+    sha256 = "0q0mndqrhvnlp2k6cd88fcd748w0s5j3y6j6a4fdgmhxzck7s3zv";
     fetchSubmodules = true;
   };
   kklib = stdenv.mkDerivation {
