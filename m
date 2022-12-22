From: "LeixB" <abone9999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: set meta.mainProgram
Date: Thu, 22 Dec 2022 14:41:54 +0000
Message-ID: <207266.patch.abbe1233a4e7@nixpkgs.nixlore.dev>
In-Reply-To: <207266@nixpkgs.nixlore.dev>
References: <207266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207266/commits/abbe1233a4e75b11e669ba803b3022c086f05f50
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/miniupnpc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index 6f22d6fb6339..4a11226af02c 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     description = "A client that implements the UPnP Internet Gateway Device (IGD) specification";
     platforms = with platforms; linux ++ freebsd ++ darwin;
     license = licenses.bsd3;
+    mainProgram = "upnpc";
   };
 }
