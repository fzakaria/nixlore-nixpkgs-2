From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crystal: remove broken crystal2nix attribute
Date: Sun, 09 Jan 2022 22:09:57 +0000
Message-ID: <154194.patch.4343ce350dc7@nixpkgs.nixlore.dev>
In-Reply-To: <154194@nixpkgs.nixlore.dev>
References: <154194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154194/commits/4343ce350dc78b6d945cdeb1a9c53f3cab3b137b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 705ba157ec5e..4ac820b7e015 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -254,6 +254,4 @@ rec {
   };
 
   crystal = crystal_1_2;
-
-  crystal2nix = callPackage ./crystal2nix.nix { };
 }
