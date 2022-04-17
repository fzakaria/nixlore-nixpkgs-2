From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] svt-av1: replace chiiruno with Madouura
Date: Sun, 17 Apr 2022 18:54:31 +0000
Message-ID: <169096.patch.aaf76659c7f2@nixpkgs.nixlore.dev>
In-Reply-To: <169096@nixpkgs.nixlore.dev>
References: <169096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169096/commits/aaf76659c7f2cd52908d8f4941e570a0020aa5ab
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/svt-av1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
index 469f76fdc2b2..3c45f2608ebf 100644
--- a/pkgs/tools/video/svt-av1/default.nix
+++ b/pkgs/tools/video/svt-av1/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.unix;
     broken = stdenv.isAarch64; # undefined reference to `cpuinfo_arm_linux_init'
-    maintainers = with maintainers; [ chiiruno ];
+    maintainers = with maintainers; [ Madouura ];
   };
 }
