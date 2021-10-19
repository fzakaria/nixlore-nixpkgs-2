From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] picom-next: fix maintainers, rev and whitespace
Date: Tue, 19 Oct 2021 05:14:17 +0000
Message-ID: <142171.patch.059ac85546e1@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/059ac85546e1e351774d66fa13863f41bd7aec70
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 997470d29438..09ebe942b2af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28862,14 +28862,14 @@ with pkgs;
   picom = callPackage ../applications/window-managers/picom {};
 
   picom-next = picom.overrideAttrs (oldAttrs: rec {
-    version="vNext";
+    version = "vNext";
       src = fetchFromGitHub {
       owner = "yshui";
       repo = "picom";
-      rev = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
+      rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
       sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
   };
-    maintainers = with maintainers; [ GKasparov ];
+    maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
   });
 
   xd = callPackage ../applications/networking/p2p/xd {};
