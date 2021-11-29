From: "dantefromhell" <90508808+dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix edk2 dependency
Date: Mon, 29 Nov 2021 22:42:27 +0000
Message-ID: <147948.patch.38a2cd62f947@nixpkgs.nixlore.dev>
In-Reply-To: <147948@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948/commits/38a2cd62f9470ba8af034d75289d69599031be90
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index d243848437b3..5e2e2324d753 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , stdenv
 , makeWrapper
+, edk2
 , qemu
 , gnugrep
 , lsb-release
@@ -20,7 +21,6 @@
 }:
 let
   runtimePaths = [
-    edk2
     qemu
     gnugrep
     jq
