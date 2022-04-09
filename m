From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Tryout lib import
Date: Sat, 09 Apr 2022 12:35:19 +0000
Message-ID: <167989.patch.99f33f59e20d@nixpkgs.nixlore.dev>
In-Reply-To: <167989@nixpkgs.nixlore.dev>
References: <167989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167989/commits/99f33f59e20d727da2e28f0c73e4ee842d6322a1
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/stellar-horizon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/stellar-horizon/default.nix b/pkgs/applications/blockchains/stellar-horizon/default.nix
index ac4478141403..c246a9d30ea6 100644
--- a/pkgs/applications/blockchains/stellar-horizon/default.nix
+++ b/pkgs/applications/blockchains/stellar-horizon/default.nix
@@ -1,6 +1,6 @@
-with import <nixpkgs> {};
+#with import <nixpkgs> {};
 
-#{ lib, stdenv, buildGoModule, fetchFromGitHub }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub }:
 
 #let
 #  # A list of binaries to put into separate outputs
