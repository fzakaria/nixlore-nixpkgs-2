From: "max-amb" <maxpeterambaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nwg-look: init at v0.2.4
Date: Fri, 04 Aug 2023 17:59:16 +0000
Message-ID: <247157.patch.4d1423771d14@nixpkgs.nixlore.dev>
In-Reply-To: <247157@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157/commits/4d1423771d142a659c423dfc5f7740bea10cbe27
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c692e4b4ee9d..1bd102054df5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33711,6 +33711,8 @@ with pkgs;
 
   nwg-launchers = callPackage ../applications/misc/nwg-launchers { };
 
+  nwg-look = callPackage ../applications/misc/nwg-look { };
+
   nwg-menu = callPackage ../applications/misc/nwg-menu { };
 
   nwg-panel = callPackage ../applications/misc/nwg-panel { };
