From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois@postu.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/tools/security/vault-ssh-helper/default.nix
Date: Sat, 02 Sep 2023 16:46:46 +0000
Message-ID: <252973.patch.8aba1d4c6003@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973/commits/8aba1d4c600376b531e929b9ad39f86603c5d78b
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily <git@emilylange.de>
---
 pkgs/tools/security/vault-ssh-helper/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vault-ssh-helper/default.nix b/pkgs/tools/security/vault-ssh-helper/default.nix
index dd1287093b10a..fd63744f73216 100644
--- a/pkgs/tools/security/vault-ssh-helper/default.nix
+++ b/pkgs/tools/security/vault-ssh-helper/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, buildGoModule, installShellFiles, nixosTests
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+, nixosTests
 , makeWrapper
 , gawk
 , glibc
