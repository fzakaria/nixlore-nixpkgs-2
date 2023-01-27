From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing space
Date: Fri, 27 Jan 2023 02:38:47 +0000
Message-ID: <212883.patch.7f3d3216d533@nixpkgs.nixlore.dev>
In-Reply-To: <212883@nixpkgs.nixlore.dev>
References: <212883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212883/commits/7f3d3216d5331d689e93bd3a6c2f606fedd219ff
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epson-201202w/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index fb270a878fec..a37b3064278f 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     chmod +x configure
   '';
-  
+
   ldflags = [
     "-Wl"
     "--no-as-needed"
