From: "Tony Finn" <git@tonyfinn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: 0.50.2 -> 0.52.1
Date: Tue, 11 Apr 2023 18:05:40 +0000
Message-ID: <225783.patch.65a1084e4119@nixpkgs.nixlore.dev>
In-Reply-To: <225783@nixpkgs.nixlore.dev>
References: <225783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225783/commits/65a1084e4119badb1c4c1f2f24dca1b6d952fda8
X-GitHub-Login: tonyfinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest version of openttd-jgrpp. Upstream changelog: https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp/jgrpp-changelog.md
---
 pkgs/games/openttd/jgrpp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
index 12f4660ba3d4..67daa9a15188 100644
--- a/pkgs/games/openttd/jgrpp.nix
+++ b/pkgs/games/openttd/jgrpp.nix
@@ -2,13 +2,13 @@
 
 openttd.overrideAttrs (oldAttrs: rec {
   pname = "openttd-jgrpp";
-  version = "0.50.3";
+  version = "0.52.1";
 
   src = fetchFromGitHub rec {
     owner = "JGRennison";
     repo = "OpenTTD-patches";
     rev = "jgrpp-${version}";
-    hash = "sha256-VJ8Qd4wiFbX/aY8pEWlh9wEjML0c7P8yrOC1fiQD7ts=";
+    hash = "sha256-1coNn+L4DrkqyOOnDyNpzCnIe/pOzGSB5+DNs8ETdGU=";
   };
 
   buildInputs = oldAttrs.buildInputs ++ [ zstd ];
