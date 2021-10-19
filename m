From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] picom-next: fix maintainers path
Date: Tue, 19 Oct 2021 05:14:18 +0000
Message-ID: <142171.patch.164007805e69@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/164007805e6921372783f00d173bf81fb89962f1
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09ebe942b2af..a1e4eb1b47be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28869,7 +28869,7 @@ with pkgs;
       rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
       sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
   };
-    maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
+    meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
   });
 
   xd = callPackage ../applications/networking/p2p/xd {};
