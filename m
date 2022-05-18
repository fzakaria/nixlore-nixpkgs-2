From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cgit-pink: remove duplicate maintainer entry
Date: Wed, 18 May 2022 10:36:18 +0000
Message-ID: <173480.patch.4f6b6e05026c@nixpkgs.nixlore.dev>
In-Reply-To: <173480@nixpkgs.nixlore.dev>
References: <173480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173480/commits/4f6b6e05026c3d1c969bfd59866dd1c44e159d3c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm already added through common.nix.
---
 .../applications/version-management/git-and-tools/cgit/pink.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/cgit/pink.nix b/pkgs/applications/version-management/git-and-tools/cgit/pink.nix
index 75e99a06b1d8..a109fdcd280e 100644
--- a/pkgs/applications/version-management/git-and-tools/cgit/pink.nix
+++ b/pkgs/applications/version-management/git-and-tools/cgit/pink.nix
@@ -19,5 +19,5 @@ callPackage (import ./common.nix rec {
 
   homepage = "https://git.causal.agency/cgit-pink/about/";
   description = "cgit fork aiming for better maintenance";
-  maintainers = with lib.maintainers; [ qyliss sternenseemann ];
+  maintainers = with lib.maintainers; [ sternenseemann ];
 }) {}
