From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] metabase: 0.46.6.1 -> 0.46.7
Date: Sat, 02 Sep 2023 21:51:53 +0000
Message-ID: <253002.patch.7b14ed8863db@nixpkgs.nixlore.dev>
In-Reply-To: <253002@nixpkgs.nixlore.dev>
References: <253002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253002/commits/7b14ed8863dbc13f6c016a8a01b01ac339e6194e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-37470.

Changelogs:
https://github.com/metabase/metabase/releases/tag/v0.46.7
https://github.com/metabase/metabase/releases/tag/v0.46.6.4
https://github.com/metabase/metabase/releases/tag/v0.46.6.3
https://github.com/metabase/metabase/releases/tag/v0.46.6.2
(cherry picked from commit c2cd085fec1f649189491c8dffc1c30e00cd9b39)
---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 84d6351379ecc..29ca27b165891 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.46.6.1";
+  version = "0.46.7";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-EtJnv1FaI4lEu2X87tHvg/WuY0UcEa1bf3rb6vYS5cY=";
+    hash = "sha256-LGtjzODVkoOr8yGcE+fpgMzINQG3lBchTujTsZGgARU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
