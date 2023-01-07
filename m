From: "Daniel Wagenknecht" <dwagenk@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kodi-packages: use kodi release name from kodi package
Date: Sat, 07 Jan 2023 22:52:04 +0000
Message-ID: <209580.patch.a29225be1dcd@nixpkgs.nixlore.dev>
In-Reply-To: <209580@nixpkgs.nixlore.dev>
References: <209580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209580/commits/a29225be1dcd352a7462e117332e285e2a9b16b4
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/kodi-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 7891669e0fce..2377b6a9eded 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -9,7 +9,7 @@ in
 let self = rec {
 
   addonDir = "/share/kodi/addons";
-  rel = "Matrix";
+  rel = kodi.kodiReleaseName;
 
   callPackage = newScope self;
 
