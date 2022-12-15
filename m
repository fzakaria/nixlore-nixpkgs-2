From: "Patrick Nuckolls" <d.junkpobox+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/system/mcron/default.nix
Date: Thu, 15 Dec 2022 20:51:30 +0000
Message-ID: <206300.patch.7419fd2929c6@nixpkgs.nixlore.dev>
In-Reply-To: <206300@nixpkgs.nixlore.dev>
References: <206300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206300/commits/7419fd2929c6f25bbef7706bb49bb624cff59466
X-GitHub-Login: YourFin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/system/mcron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/mcron/default.nix b/pkgs/tools/system/mcron/default.nix
index d33a1b89ef50..d0bb370396a9 100644
--- a/pkgs/tools/system/mcron/default.nix
+++ b/pkgs/tools/system/mcron/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sed -E -i '/chmod u\+s/d' Makefile.in
   '';
 
-  nativeBuildInputs = [ pkg-config guile ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ guile ];
 
   doCheck = true;
