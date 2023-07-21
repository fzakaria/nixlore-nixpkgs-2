From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.46.6 -> 0.46.6.1
Date: Fri, 21 Jul 2023 14:08:24 +0000
Message-ID: <244672.patch.9d17ec27dcbf@nixpkgs.nixlore.dev>
In-Reply-To: <244672@nixpkgs.nixlore.dev>
References: <244672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244672/commits/9d17ec27dcbf30206ca6c493ab9a0ba42f753116
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/metabase/metabase/releases/tag/v0.46.6.1

> Upgrade your Metabase installation IMMEDIATELY.
>
> A recently discovered security vulnerability almost certainly affects you, and we recommend you upgrade your Metabase Installation right away.

diff: https://github.com/metabase/metabase/compare/v1.46.6...v0.46.6.1
---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 63dfb8b79be1..84d6351379ec 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.46.6";
+  version = "0.46.6.1";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-hREGkZDlTQjN012/iTM8IDHrW722N+4gVGtsVH6R5ko=";
+    hash = "sha256-EtJnv1FaI4lEu2X87tHvg/WuY0UcEa1bf3rb6vYS5cY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
