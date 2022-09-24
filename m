From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] switching to python3Minimal
Date: Sat, 24 Sep 2022 04:31:00 +0000
Message-ID: <192694.patch.eabb6cd8c9b9@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694/commits/eabb6cd8c9b9a47eb7886b61d050ac54aa91e291
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mini-compile-commands/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
index b8e82af37e2a..d9425643672b 100644
--- a/pkgs/development/tools/mini-compile-commands/default.nix
+++ b/pkgs/development/tools/mini-compile-commands/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, python3
+, python3Minimal
 }:
 
 rec {
@@ -33,7 +33,7 @@ rec {
 
     # specifying python environment variable so that it gets substituted
     # during install phase
-    python = python3;
+    python = python3Minimal;
 
     installPhase = ''
       mkdir -p $out/bin
