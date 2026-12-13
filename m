From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.5 -> 4.10.6
Date: Sun, 13 Dec 2026 16:45:22 +0000
Message-ID: <601926.patch.66e9a6e77afc@nixpkgs.nixlore.dev>
In-Reply-To: <601926@nixpkgs.nixlore.dev>
References: <601926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601926/commits/66e9a6e77afcaa0f90b060a5ea819c5d461df3e5
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.6
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index d9afac42fab6..5dd894a41e36 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -106,11 +106,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.5";
+  version = "4.10.6";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-GtIsDt4UfZUs+eqjWmHCMnsF+z2QspUjQ5JVnLL4Zq0=";
+    hash = "sha256-kUJjeS5mklLgwL4PTWcaGCk078K+SrcVduWtdTy8Sgk=";
   };
 
   patches = [
