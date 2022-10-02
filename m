From: "Jonathan Wright" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/libraries/libnut/default.nix
Date: Sun, 02 Oct 2022 17:33:34 +0000
Message-ID: <194104.patch.9a41533476eb@nixpkgs.nixlore.dev>
In-Reply-To: <194104@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104/commits/9a41533476ebb5a32b28dc9b8b46c2c1ee41497f
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/development/libraries/libnut/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
index 629b521516b9..6b338eab9e62 100644
--- a/pkgs/development/libraries/libnut/default.nix
+++ b/pkgs/development/libraries/libnut/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, lib, fetchgit }:
+{ stdenv
+, lib
+, fetchgit
+}:
 stdenv.mkDerivation rec {
   pname = "libnut";
   version = "unstable-2020-11-06";
