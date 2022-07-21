From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/system/kanata/default.nix
Date: Thu, 21 Jul 2022 17:00:22 +0000
Message-ID: <182358.patch.018dadc99212@nixpkgs.nixlore.dev>
In-Reply-To: <182358@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358/commits/018dadc99212eeb7f87e11162d8061ac3b9fc981
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/tools/system/kanata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index 56d7f7c88d73..e3a377163e3e 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-uhN1UdwtU0C0/lpxUYoCcMLABFTPNO5wKsIGOBnFpzw=";
 
-  buildFeatures = lib.lists.optional withCmd "cmd";
+  buildFeatures = lib.optional withCmd "cmd";
 
   nativeBuildInputs = [ pkg-config ];
 
