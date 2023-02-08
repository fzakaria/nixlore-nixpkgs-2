From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boundary: 0.11.0 -> 0.12.0
Date: Wed, 08 Feb 2023 22:19:54 +0000
Message-ID: <215391.patch.43a86a8daa15@nixpkgs.nixlore.dev>
In-Reply-To: <215391@nixpkgs.nixlore.dev>
References: <215391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215391/commits/43a86a8daa15a4a9a1dcd0466f907e04d2847763
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hashicorp/boundary/blob/v0.12.0/CHANGELOG.md
---
 pkgs/tools/networking/boundary/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
index 3721944575f4..930b82b18fd1 100644
--- a/pkgs/tools/networking/boundary/default.nix
+++ b/pkgs/tools/networking/boundary/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "boundary";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src =
     let
@@ -15,10 +15,10 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       sha256 = selectSystem {
-        x86_64-linux = "sha256-Dje9uSdE0KBX6bqx4nOtkzeeZvlHFqIlETAEbnw2tp0=";
-        aarch64-linux = "sha256-0eSqfTwViFdDEoQ5kKjmJI+3jfmk1ZwJQh/UIM7LsA4=";
-        x86_64-darwin = "sha256-9cxBdp4BxwtfSsvRr5ZSCeMWvttf1r8WaNV38DG0Iog=";
-        aarch64-darwin = "sha256-04Jhvu742jx3yNCLVa1rbgS1A+Zb7CCuYkQ5OyQbVc0=";
+        x86_64-linux = "sha256-x/uDKxA1xglMNtHKRINOYGtseM31d3UL5O3wk5+rW4E=";
+        aarch64-linux = "sha256-wS5H97iHY0s9e9WHo2rYINJaEBcngmFhcfK9uzS6Ouo=";
+        x86_64-darwin = "sha256-xbBUZlhvdoT0SHqjm+gaWbdXJWoJ7LBy+YbV+0Dsl0c=";
+        aarch64-darwin = "sha256-EagFwNPMvbYu90PkX+gmqZL/PdcVZTyzxZO1GZZh3OA=";
       };
     in
     fetchzip {
