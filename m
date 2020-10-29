From: "Matthew Kenigsberg" <matthewkenigsberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alibuild: use python3
Date: Thu, 29 Oct 2020 23:09:01 +0000
Message-ID: <102111.patch.f5e3f546e720@nixpkgs.nixlore.dev>
In-Reply-To: <102111@nixpkgs.nixlore.dev>
References: <102111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102111/commits/f5e3f546e720b9cc96cfa356f7a8df0f9d261710
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps #101964
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a37fab7ec3db..4420bf8489dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28271,7 +28271,7 @@ in
   undervolt = callPackage ../os-specific/linux/undervolt { };
 
   alibuild = callPackage ../development/tools/build-managers/alibuild {
-    python = python27;
+    python = python3;
   };
 
   tsung = callPackage ../applications/networking/tsung {};
