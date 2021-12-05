From: =?utf-8?q?Martin_K=C3=BChl?= <martin.kuehl@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redo-apenwarr: 0.42c -> 0.42d
Date: Sun, 05 Dec 2021 13:23:23 +0000
Message-ID: <148708.patch.a707ff8c99a2@nixpkgs.nixlore.dev>
In-Reply-To: <148708@nixpkgs.nixlore.dev>
References: <148708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148708/commits/a707ff8c99a25ef0c8d6d3cb1980790c9f791915
X-GitHub-Login: mkhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/redo-apenwarr/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/redo-apenwarr/default.nix b/pkgs/development/tools/build-managers/redo-apenwarr/default.nix
index 638f10f01873..460ee0041472 100644
--- a/pkgs/development/tools/build-managers/redo-apenwarr/default.nix
+++ b/pkgs/development/tools/build-managers/redo-apenwarr/default.nix
@@ -4,13 +4,13 @@
 }: stdenv.mkDerivation rec {
 
   pname = "redo-apenwarr";
-  version = "0.42c";
+  version = "0.42d";
 
   src = fetchFromGitHub rec {
     owner = "apenwarr";
     repo = "redo";
     rev = "${repo}-${version}";
-    sha256 = "0kc2gag1n5583195gs38gjm8mb7in9y70c07fxibsay19pvvb8iw";
+    sha256 = "/QIMXpVhVLAIJa3LiOlRKzbUztIWZygkWZUKN4Nrh+M=";
   };
 
   postPatch = ''
