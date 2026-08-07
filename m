From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] autoenv: fix version date
Date: Fri, 07 Aug 2026 01:27:15 +0000
Message-ID: <550063.patch.9a950e22a698@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/9a950e22a698c94bd7e940701a434eca38f1d373
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hyperupcall/autoenv/commit/90241f182d6a7c96e9de8a25c1eccaf2a2d1b43a was made at 2024-09-30
---
 pkgs/by-name/au/autoenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autoenv/package.nix b/pkgs/by-name/au/autoenv/package.nix
index 687ac797971b..348ea0901a33 100644
--- a/pkgs/by-name/au/autoenv/package.nix
+++ b/pkgs/by-name/au/autoenv/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "autoenv";
-  version = "0-unstable-2024-10-16";
+  version = "0-unstable-2024-09-30";
 
   src = fetchFromGitHub {
     owner = "hyperupcall";
