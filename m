From: "Addison Omead Amiri" <95234977+mercuryaddison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.45.2.1 -> 0.46.1
Date: Thu, 06 Apr 2023 19:25:44 +0000
Message-ID: <225033.patch.98e736d09e16@nixpkgs.nixlore.dev>
In-Reply-To: <225033@nixpkgs.nixlore.dev>
References: <225033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225033/commits/98e736d09e166f11464a5925741d64e6637f645f
X-GitHub-Login: mercuryaddison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 78eea7364ace..1455bed9582f 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.45.2.1";
+  version = "0.46.1";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-m891fWpY0W100MFyYtiL6fcZPrEW34cdo+61dj7cJvM=";
+    hash = "sha256-4hiXzd8YZJiewG0voh4/ryb3NwBHKrw3lKpUPA5nCdw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
