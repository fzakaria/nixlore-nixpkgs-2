From: "divanorama" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Drop trailing whitespace
Date: Wed, 21 Oct 2020 22:22:36 +0000
Message-ID: <101292.patch.68416f9df3f3@nixpkgs.nixlore.dev>
In-Reply-To: <101292@nixpkgs.nixlore.dev>
References: <101292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101292/commits/68416f9df3f3cd13926d20974f0510bd060d42ab
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_git/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix
index d6a7117316be..2fac4f4ae9a4 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix
@@ -294,7 +294,7 @@ stdenv.mkDerivation rec {
     };
 
   src_for_updater = stdenv.mkDerivation rec {
-    name = "updater-sources"; 
+    name = "updater-sources";
     inherit src;
     buildInputs = [ unzip ];
     inherit sourceRoot;
