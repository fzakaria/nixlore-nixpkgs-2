From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Update pkgs/servers/photoprism/libtensorflow.nix
Date: Sat, 30 Apr 2022 00:11:53 +0000
Message-ID: <170953.patch.5a88bbc45723@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/5a88bbc4572345dff245c48fd5d13e0045695ffc
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/libtensorflow.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
index 1928a1b1c2f9..5b3e5616aa84 100644
--- a/pkgs/servers/photoprism/libtensorflow.nix
+++ b/pkgs/servers/photoprism/libtensorflow.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
       sha256 = {
         x86_64-linux = "sha256-bZAC3PJxqcjuGM4RcNtzYtkg3FD3SrO5beDsPoKenzc=";
         aarch64-linux = "sha256-qnj4vhSWgrk8SIjzIH1/4waMxMsxMUvqdYZPaSaUJRk=";
-      }.${system} or (throw "Unsupported system");
+      }.${system};
 
       url =
         let
