From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minidlna: 1.3.2 -> 1.3.3
Date: Thu, 22 Jun 2023 09:17:50 +0000
Message-ID: <239144.patch.4ba62506cb4c@nixpkgs.nixlore.dev>
In-Reply-To: <239144@nixpkgs.nixlore.dev>
References: <239144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239144/commits/4ba62506cb4c9f4dd17986a4e59bfe79319a8cfe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98586c419d710a035e123b12d7970a4ba711d869)
---
 pkgs/tools/networking/minidlna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/minidlna/default.nix b/pkgs/tools/networking/minidlna/default.nix
index 84dc5db9c1a5..2a1eeb0fa4b5 100644
--- a/pkgs/tools/networking/minidlna/default.nix
+++ b/pkgs/tools/networking/minidlna/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "minidlna";
-  version = "1.3.2";
+  version = "1.3.3";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://git.code.sf.net/p/${pname}/git";
     rev = "v${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-v+puglrbuLqHIAbrO7bhOA0npc/GYp0Bdi3DnD9qyII=";
+    hash = "sha256-InsSguoGi1Gp8R/bd4/c16xqRuk0bRsgw7wvcbokgKo=";
   };
 
   preConfigure = ''
