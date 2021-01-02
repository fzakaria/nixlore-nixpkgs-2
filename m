From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_2-dev: change pname/version to use unstable format
Date: Sat, 02 Jan 2021 23:36:41 +0000
Message-ID: <108270.patch.2e7ccd2c2c92@nixpkgs.nixlore.dev>
In-Reply-To: <108270@nixpkgs.nixlore.dev>
References: <108270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108270/commits/2e7ccd2c2c929b05172a33d685b8635211e33eee
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise this causes problems with stable go versions and nix-env
---
 pkgs/development/compilers/go/2-dev.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
index 44ee67ca8f6a..9af08dde19e8 100644
--- a/pkgs/development/compilers/go/2-dev.nix
+++ b/pkgs/development/compilers/go/2-dev.nix
@@ -35,8 +35,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  pname = "go";
-  version = "2";
+  pname = "go2-unstable";
+  version = "2020-12-08";
 
   src = fetchgit {
     url = https://go.googlesource.com/go;
