From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.44.6.1 -> 0.44.7
Date: Sat, 27 May 2023 10:09:41 +0000
Message-ID: <234401.patch.2abc3f691021@nixpkgs.nixlore.dev>
In-Reply-To: <234401@nixpkgs.nixlore.dev>
References: <234401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234401/commits/2abc3f6910216b89bf04f2aca60bf6cc14acd23c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-32680.

Changelog:
https://github.com/metabase/metabase/releases/tag/v0.44.7
---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 2f40a67cf28e..8bcb3a654e2d 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.44.6.1";
+  version = "0.44.7";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-taRyZ4k8HWAKf6Xx/WQ0wTWUof3ugc60RnHMUTGdYSM=";
+    hash = "sha256-ZATRXOld1qR0mCbGeB6sW+h4lOLTBEIXEH8orwYpfN4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
