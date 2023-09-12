From: "pmenke" <info@pmenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix_workspace: remove myself from maintainer list
Date: Tue, 12 Sep 2023 17:04:29 +0000
Message-ID: <254793.patch.8c75228eab5a@nixpkgs.nixlore.dev>
In-Reply-To: <254793@nixpkgs.nixlore.dev>
References: <254793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254793/commits/8c75228eab5a7d5aed4b859c54b145cf1e0a0e32
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer able to test new versions of this package, as I no longer have access to any citrix infrastructure.
---
 .../applications/networking/remote/citrix-workspace/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index cd5f21a15ed8..052369bfcc92 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -216,7 +216,7 @@ stdenv.mkDerivation rec {
     description = "Citrix Workspace";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ pmenke michaeladler ];
+    maintainers = with maintainers; [ michaeladler ];
     inherit homepage;
   };
 }
