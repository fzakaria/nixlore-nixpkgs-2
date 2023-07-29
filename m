From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xine-lib: split outputs
Date: Sat, 29 Jul 2023 16:33:18 +0000
Message-ID: <246070.patch.4feade14589c@nixpkgs.nixlore.dev>
In-Reply-To: <246070@nixpkgs.nixlore.dev>
References: <246070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246070/commits/4feade14589cb2b9be008e9817b3113fe58a7c8c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/xine/lib.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/xine/lib.nix b/pkgs/applications/video/xine/lib.nix
index bde01d640254..ec3a64208267 100644
--- a/pkgs/applications/video/xine/lib.nix
+++ b/pkgs/applications/video/xine/lib.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XxDW1xikpRwX7RsysDHU+bgLBh6CdlNbK+MeWsS3Xm8=";
   };
 
+  outputs = [ "out" "dev" "man" ];
+
   nativeBuildInputs = [
     autoreconfHook
     perl
