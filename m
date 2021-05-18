From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koka: 2.1.1 -> 2.1.2
Date: Tue, 18 May 2021 19:48:08 +0000
Message-ID: <123574.patch.34bb81e9e9f9@nixpkgs.nixlore.dev>
In-Reply-To: <123574@nixpkgs.nixlore.dev>
References: <123574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123574/commits/34bb81e9e9f9361485c9040817a8c2e63c4dce18
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/koka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
index 6523dcca2f62..93f6dbfc7895 100644
--- a/pkgs/development/compilers/koka/default.nix
+++ b/pkgs/development/compilers/koka/default.nix
@@ -4,12 +4,12 @@
 , parsec, process, regex-compat, text, time }:
 
 let
-  version = "2.1.1";
+  version = "2.1.2";
   src = fetchFromGitHub {
     owner = "koka-lang";
     repo = "koka";
     rev = "v${version}";
-    sha256 = "sha256-cq+dljfTKJh5NgwQfxQQP9jRcg2PQxxBVEgQ59ll36o=";
+    sha256 = "0d76kxfh505bamlnnimgpccjp9cmymn9lv35y6m62ls9q2qx3vd1";
     fetchSubmodules = true;
   };
   kklib = stdenv.mkDerivation {
