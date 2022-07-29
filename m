From: "Greg Bowyer" <gbowyer@fastmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update cargo-raze to 0.16
Date: Fri, 29 Jul 2022 22:37:51 +0000
Message-ID: <183845.patch.20839100667a@nixpkgs.nixlore.dev>
In-Reply-To: <183845@nixpkgs.nixlore.dev>
References: <183845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183845/commits/20839100667a75894de411eb49e382a1e70a962f
X-GitHub-Login: GregBowyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially from my overlay

I am sure I have done this wrong
https://imgflip.com/meme/16586984/I-have-no-idea-what-im-doing-dog
---
 pkgs/development/tools/rust/cargo-raze/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-raze/default.nix b/pkgs/development/tools/rust/cargo-raze/default.nix
index 0299fe516d94..d79a7078b42a 100644
--- a/pkgs/development/tools/rust/cargo-raze/default.nix
+++ b/pkgs/development/tools/rust/cargo-raze/default.nix
@@ -3,17 +3,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-raze";
-  version = "0.12.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = pname;
     rev = "v${version}";
-    sha256 = "161m4y6i4sgqi9mg3f3348f5cr0m45vhix4a4bcw54wnmhiklnnl";
+    sha256 = "sha256-ip0WuBn1b7uN/pAhOl5tfmToK73ZSHK7rucdtufsbCQ";
   };
   sourceRoot = "source/impl";
 
-  cargoSha256 = "1vlywdq0bx6b1k3w1grisca0hvv2s4s88yxq7bil8nhm5ghjgxdr";
+  cargoSha256 = "sha256-JvvUlAva4h1AkHwJW/5r5ZHVkN0Rl12uKEgMLz+5IbM";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ curl libgit2 openssl ]
