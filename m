From: "Ana Hobden" <operator@hoverbear.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vimPlugins.LanguageClient-neovim:_0.1.160_=E2=86=92?= =?utf-8?q?_0.1.161?=
Date: Sun, 18 Apr 2021 06:12:42 +0000
Message-ID: <119774.patch.63fca8b610c0@nixpkgs.nixlore.dev>
In-Reply-To: <119774@nixpkgs.nixlore.dev>
References: <119774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119774/commits/63fca8b610c01a3382ea190989f886d3e2c99015
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ana Hobden <operator@hoverbear.org>
---
 pkgs/misc/vim-plugins/overrides.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index f0f1ec2cc3e7..9d07ee434f5b 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -106,19 +106,19 @@ self: super: {
 
   LanguageClient-neovim =
     let
-      version = "0.1.160";
+      version = "0.1.161";
       LanguageClient-neovim-src = fetchFromGitHub {
         owner = "autozimu";
         repo = "LanguageClient-neovim";
         rev = version;
-        sha256 = "143cifahav1pfmpx3j1ihx433jrwxf6z27s0wxndgjkd2plkks58";
+        sha256 = "Z9S2ie9RxJCIbmjSV/Tto4lK04cZfWmK3IAy8YaySVI=";
       };
       LanguageClient-neovim-bin = rustPlatform.buildRustPackage {
         pname = "LanguageClient-neovim-bin";
         inherit version;
         src = LanguageClient-neovim-src;
 
-        cargoSha256 = "0mf94j85awdcqa6cyb89bipny9xg13ldkznjf002fq747f55my2a";
+        cargoSha256 = "H34UqJ6JOwuSABdOup5yKeIwFrGc83TUnw1ggJEx9o4=";
         buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
 
         # FIXME: Use impure version of CoreFoundation because of missing symbols.
