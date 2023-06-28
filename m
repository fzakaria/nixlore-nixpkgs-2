From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kpmcore: 23.04.1 -> 23.08.3
Date: Wed, 28 Jun 2023 19:20:39 +0000
Message-ID: <240396.patch.89863dcb6bbc@nixpkgs.nixlore.dev>
In-Reply-To: <240396@nixpkgs.nixlore.dev>
References: <240396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240396/commits/89863dcb6bbcecf8cc1e0a512e7860ec37febeb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kpmcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
index 260a94e06ade..399fc4e5a158 100644
--- a/pkgs/development/libraries/kpmcore/default.nix
+++ b/pkgs/development/libraries/kpmcore/default.nix
@@ -12,11 +12,11 @@
 stdenv.mkDerivation rec {
   pname = "kpmcore";
   # NOTE: When changing this version, also change the version of `partition-manager`.
-  version = "23.04.1";
+  version = "23.08.3";
 
   src = fetchurl {
     url = "mirror://kde/stable/release-service/${version}/src/${pname}-${version}.tar.xz";
-    hash = "sha256-NFIq8CZwYvpqDOOYLlBqoGdgfNPsyf15FkB3dToDCB8=";
+    hash = "sha256-KKuEuaOyLId/X1wmYW2K00LD8F7CsLZkfT7fXN9qY5M=";
   };
 
   patches = [
