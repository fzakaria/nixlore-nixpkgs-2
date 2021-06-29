From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bspwm: remove myself as maintainer
Date: Tue, 29 Jun 2021 19:31:48 +0000
Message-ID: <128656.patch.0877a5a2fddf@nixpkgs.nixlore.dev>
In-Reply-To: <128656@nixpkgs.nixlore.dev>
References: <128656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128656/commits/0877a5a2fddff02546dff01a3890450762d168f7
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/bspwm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/bspwm/default.nix b/pkgs/applications/window-managers/bspwm/default.nix
index c07c3389e3c0..e7c0eecbf82e 100644
--- a/pkgs/applications/window-managers/bspwm/default.nix
+++ b/pkgs/applications/window-managers/bspwm/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A tiling window manager based on binary space partitioning";
     homepage = "https://github.com/baskerville/bspwm";
-    maintainers = with maintainers; [ meisternu epitrochoid rvolosatovs ];
+    maintainers = with maintainers; [ meisternu epitrochoid ];
     license = licenses.bsd2;
     platforms = platforms.linux;
   };
