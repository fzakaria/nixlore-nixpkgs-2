From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hdfview: add jiegec to maintainers
Date: Fri, 08 Jul 2022 03:23:24 +0000
Message-ID: <180613.patch.433b6710665e@nixpkgs.nixlore.dev>
In-Reply-To: <180613@nixpkgs.nixlore.dev>
References: <180613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180613/commits/433b6710665e99befaa61ce3ab089cd6e99101df
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add jiegec to maintainer list of hdfview.
---
 pkgs/tools/misc/hdfview/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
index 9a2ee1f0b66d..23e2a72557f6 100644
--- a/pkgs/tools/misc/hdfview/default.nix
+++ b/pkgs/tools/misc/hdfview/default.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.free; # BSD-like
     homepage = "https://portal.hdfgroup.org/display/HDFVIEW/HDFView";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ jiegec ];
   };
 }
