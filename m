From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Update pkgs/servers/photoprism/libtensorflow.nix
Date: Sat, 30 Apr 2022 00:11:54 +0000
Message-ID: <170953.patch.816ad70758f8@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/816ad70758f8976f2ecf07c0e2b9bdc8762df2b9
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/libtensorflow.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
index 5b3e5616aa84..82c9da86c2a3 100644
--- a/pkgs/servers/photoprism/libtensorflow.nix
+++ b/pkgs/servers/photoprism/libtensorflow.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
           systemName = {
             x86_64-linux = "amd64";
             aarch64-linux = "arm64";
-          }.${system} or (throw "Unsupported system");
+          }.${system};
         in
         "https://dl.photoprism.app/tensorflow/${systemName}/libtensorflow-${systemName}-${version}.tar.gz";
     })
