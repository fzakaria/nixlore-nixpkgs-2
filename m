From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] Link to documentation
Date: Wed, 04 Jan 2023 17:30:34 +0000
Message-ID: <209067.patch.49bdef831e9b@nixpkgs.nixlore.dev>
In-Reply-To: <209067@nixpkgs.nixlore.dev>
References: <209067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209067/commits/49bdef831e9b7e2de0599c66cc4aa9508130fef7
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @domenkozar

Co-authored-by: Domen Kožar <domen@enlambda.com>
(cherry picked from commit 13bd3271d8e0bd6c9eeac455a9e5a6aaf5e3766e)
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
