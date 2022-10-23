From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] samsung cups driver: remove tohl from meta.maintainers list
Date: Sun, 23 Oct 2022 04:39:06 +0000
Message-ID: <197322.patch.3888878db6a9@nixpkgs.nixlore.dev>
In-Reply-To: <197322@nixpkgs.nixlore.dev>
References: <197322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197322/commits/3888878db6a9c24ac3dbac4f2cc981ddde4f6fc0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because tohl disappeared (last seen 2021-01-28).
---
 pkgs/misc/cups/drivers/samsung/1.00.36/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/samsung/1.00.36/default.nix b/pkgs/misc/cups/drivers/samsung/1.00.36/default.nix
index 564a590e0e07..fac3dfccba62 100644
--- a/pkgs/misc/cups/drivers/samsung/1.00.36/default.nix
+++ b/pkgs/misc/cups/drivers/samsung/1.00.36/default.nix
@@ -112,6 +112,6 @@ in stdenv.mkDerivation rec {
     # Tested on linux-x86_64. Might work on linux-i386.
     # Probably won't work on anything else.
     platforms = platforms.linux;
-    maintainers = with maintainers; [ tohl ];
+    maintainers = with maintainers; [ ];
   };
 }
