From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Link to documentation
Date: Tue, 20 Dec 2022 00:41:26 +0000
Message-ID: <206951.patch.13bd3271d8e0@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951/commits/13bd3271d8e0bd6c9eeac455a9e5a6aaf5e3766e
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @domenkozar

Co-authored-by: Domen Kožar <domen@enlambda.com>
---
 pkgs/top-level/darwin-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 94fa80dcd9aa..c270dd2220dd 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -205,6 +205,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
 
+  # See doc/builders/special/darwin-builder.section.md
   builder =
     let
       toGuest = builtins.replaceStrings [ "darwin" ] [ "linux" ];
