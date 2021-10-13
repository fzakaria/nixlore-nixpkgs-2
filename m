From: "Tiago Dillenburg" <TiagoDillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/applications/graphics/nsxiv/default.nix
Date: Wed, 13 Oct 2021 13:00:14 +0000
Message-ID: <141497.patch.7731e68cb9fa@nixpkgs.nixlore.dev>
In-Reply-To: <141497@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497/commits/7731e68cb9fa30700ecb0c6a09cf9e7031d23970
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/nsxiv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
index f8115dc634c7..f0c5041a407a 100644
--- a/pkgs/applications/graphics/nsxiv/default.nix
+++ b/pkgs/applications/graphics/nsxiv/default.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "1na7f0hpc9g04nm7991gzaqr5gkj08n2azx833hgxcm2w1pnn1bk";
   };
 
-  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
-  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
+  configFile = optionalString (conf != null) (builtins.toFile "config.def.h" conf);
+  preBuild = optionalString (conf != null) "cp ${configFile} config.def.h";
 
   buildInputs = [ libXft imlib2 giflib libexif ];
 
