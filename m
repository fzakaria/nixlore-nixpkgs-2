From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] jack1: Remove outdated comment
Date: Wed, 26 Jul 2023 06:07:42 +0000
Message-ID: <245492.patch.d56cb7e02831@nixpkgs.nixlore.dev>
In-Reply-To: <245492@nixpkgs.nixlore.dev>
References: <245492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245492/commits/d56cb7e02831888185857611a7cc56c29ef2a036
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5097136c3a8f..6941a6bdb866 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38770,7 +38770,6 @@ with pkgs;
 
   itamae = callPackage ../tools/admin/itamae { };
 
-  # using the new configuration style proposal which is unstable
   jack1 = callPackage ../misc/jackaudio/jack1.nix { };
 
   jack2 = callPackage ../misc/jackaudio {
