From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] gitea: 1.13.3 -> 1.13.4
Date: Sat, 27 Mar 2021 18:57:47 +0000
Message-ID: <117827.patch.dcd0a22137d9@nixpkgs.nixlore.dev>
In-Reply-To: <117827@nixpkgs.nixlore.dev>
References: <117827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117827/commits/dcd0a22137d90cd5065d6290c534c2766587862f
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/go-gitea/gitea/releases/tag/v1.13.4
(cherry picked from commit 49777a74308e79f8cdaab3b44613023dc2c52739)
---
 pkgs/applications/version-management/gitea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index a0410c629148..c66a058d4da1 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -8,11 +8,11 @@ with stdenv.lib;
 
 buildGoPackage rec {
   pname = "gitea";
-  version = "1.13.3";
+  version = "1.13.4";
 
   src = fetchurl {
     url = "https://github.com/go-gitea/gitea/releases/download/v${version}/gitea-src-${version}.tar.gz";
-    sha256 = "sha256-+uuadtpDC4br+DUHpoY2aOwklpD9LxvkSqcBMC0+UHE=";
+    sha256 = "sha256-Q9wM+TGgE9oFFzg6516bG7iFNjhxOxPMLKtTHghA/OU=";
   };
 
   unpackPhase = ''
