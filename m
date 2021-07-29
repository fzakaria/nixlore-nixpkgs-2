From: "James Andariese" <james@strudelline.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/os-specific/darwin/yabai/default.nix
Date: Thu, 29 Jul 2021 02:21:15 +0000
Message-ID: <131911.patch.058d420ffb55@nixpkgs.nixlore.dev>
In-Reply-To: <131911@nixpkgs.nixlore.dev>
References: <131911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131911/commits/058d420ffb5583b9fd01a1b67d029c08e294bf8c
X-GitHub-Login: jamesandariese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorporate feedback

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/darwin/yabai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index b92adf4b073d..39ca135aee22 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-      ./xcode.patch
-    ];
+    ./xcode.patch
+  ];
 
   buildInputs = [ xxd xcode ];
 
