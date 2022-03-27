From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monit: don't abuse meta.homepage
Date: Sun, 27 Mar 2022 09:22:06 +0000
Message-ID: <165925.patch.d3fb4568b3e9@nixpkgs.nixlore.dev>
In-Reply-To: <165925@nixpkgs.nixlore.dev>
References: <165925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165925/commits/d3fb4568b3e963bb3843cb43c1b6e58f122b66b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/monit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/monit/default.nix b/pkgs/tools/system/monit/default.nix
index 4fe7f995e840..93fc74f0554d 100644
--- a/pkgs/tools/system/monit/default.nix
+++ b/pkgs/tools/system/monit/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "5.32.0";
 
   src = fetchurl {
-    url = "${meta.homepage}dist/monit-${version}.tar.gz";
+    url = "https://mmonit.com/monit/dist/monit-${version}.tar.gz";
     sha256 = "sha256-EHcFLUxOhIrEfRT5s3dU1GQZrsvoyaB+H4ackU+vMhY=";
   };
 
