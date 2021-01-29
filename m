From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deja-dup: add dconf
Date: Fri, 29 Jan 2021 06:17:20 +0000
Message-ID: <111123.patch.84698bab23d0@nixpkgs.nixlore.dev>
In-Reply-To: <111123@nixpkgs.nixlore.dev>
References: <111123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111123/commits/84698bab23d02393ab24e38a1e3ddb3d9d952861
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deja-dup needs dconf to manage user settings.
---
 pkgs/applications/backup/deja-dup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/backup/deja-dup/default.nix b/pkgs/applications/backup/deja-dup/default.nix
index 4ab491cb9a9d..b9533973ad53 100644
--- a/pkgs/applications/backup/deja-dup/default.nix
+++ b/pkgs/applications/backup/deja-dup/default.nix
@@ -17,6 +17,7 @@
 , libgpgerror
 , json-glib
 , duplicity
+, dconf
 }:
 
 stdenv.mkDerivation rec {
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
     libhandy_0
     libgpgerror
     json-glib
+    dconf
   ];
 
   mesonFlags = [
