From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 14.1.5 -> 14.4.3
Date: Thu, 25 Feb 2021 05:40:29 +0000
Message-ID: <114317.patch.3d0fe66eeecc@nixpkgs.nixlore.dev>
In-Reply-To: <114317@nixpkgs.nixlore.dev>
References: <114317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114317/commits/3d0fe66eeecc314617dcf2e6d57c749ed4fdef25
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

https://github.com/jgraph/drawio-desktop/releases/tag/v14.4.3
https://github.com/jgraph/drawio-desktop/releases/tag/v14.1.8
---
 pkgs/applications/graphics/drawio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index 31dff2f9c2d6..82007caea9a9 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "drawio";
-  version = "14.1.5";
+  version = "14.4.3";
 
   src = fetchurl {
     url = "https://github.com/jgraph/drawio-desktop/releases/download/v${version}/draw.io-x86_64-${version}.rpm";
-    hash = "sha256-dM/DGtUDnJBD4Cfhm/zbxfgBhUcIlEzlF4z3cmQuW14=";
+    hash = "sha256-0wBjZg6IvjVTzAGeXTBBZjIN6s9NxKV0r76YK9h4fFk=";
   };
 
   nativeBuildInputs = [
