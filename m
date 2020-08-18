From: "William Roe" <git@wjlr.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hikari: 2.1.1 -> 2.1.2
Date: Tue, 18 Aug 2020 21:08:21 +0000
Message-ID: <95767.patch.d5cf74b527b2@nixpkgs.nixlore.dev>
In-Reply-To: <95767@nixpkgs.nixlore.dev>
References: <95767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95767/commits/d5cf74b527b2c35a8a3256322cb9fa9034106e2c
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hikari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hikari/default.nix b/pkgs/applications/window-managers/hikari/default.nix
index 1e8f7ecd987b..9bf68adaef42 100644
--- a/pkgs/applications/window-managers/hikari/default.nix
+++ b/pkgs/applications/window-managers/hikari/default.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "hikari";
-  version = "2.1.1";
+  version = "2.1.2";
 in
 
 stdenv.mkDerivation {
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://hikari.acmelabs.space/releases/${pname}-${version}.tar.gz";
-    sha256 = "0m9akxk5kwbdi04wch4xfaahl7h3k7c6a67yjmdzqxh3bqwa8igj";
+    sha256 = "1qzbwc8dgsvp5jb4faapcrg9npsl11gq8jvhbbk2h7hj52c5lgmv";
   };
 
   nativeBuildInputs = [ pkgconfig bmake ];
