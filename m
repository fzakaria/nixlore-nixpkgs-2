From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.5 -> 4.10.6
Date: Sun, 13 Dec 2026 17:22:50 +0000
Message-ID: <601935.patch.2448597700a1@nixpkgs.nixlore.dev>
In-Reply-To: <601935@nixpkgs.nixlore.dev>
References: <601935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601935/commits/2448597700a1197dd6b9d18f8b11cd9fe72cec82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.6
(cherry picked from commit 66e9a6e77afcaa0f90b060a5ea819c5d461df3e5)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 3ba71f76ce9a..2cbadec13b8a 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -105,11 +105,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.5";
+  version = "4.10.6";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-GtIsDt4UfZUs+eqjWmHCMnsF+z2QspUjQ5JVnLL4Zq0=";
+    hash = "sha256-kUJjeS5mklLgwL4PTWcaGCk078K+SrcVduWtdTy8Sgk=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
