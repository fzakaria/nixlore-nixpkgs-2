From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/all-packages.nix
Date: Sat, 06 Mar 2021 15:32:26 +0000
Message-ID: <115261.patch.5977b9e2ec24@nixpkgs.nixlore.dev>
In-Reply-To: <115261@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261/commits/5977b9e2ec244c9da9307ee2392b02527fdfc1c3
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c90ddcd2fa21..a5e8d0c11ce4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2247,7 +2247,7 @@ in
 
   edac-utils = callPackage ../os-specific/linux/edac-utils { };
 
-  eddy = libsForQt5.callPackage ../applications/graphics/eddy {};
+  eddy = libsForQt5.callPackage ../applications/graphics/eddy { };
 
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
