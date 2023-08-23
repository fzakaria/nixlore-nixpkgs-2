From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/servers/miniflux/default.nix
Date: Wed, 23 Aug 2023 10:26:51 +0000
Message-ID: <250948.patch.7ac172e2103a@nixpkgs.nixlore.dev>
In-Reply-To: <250948@nixpkgs.nixlore.dev>
References: <250948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250948/commits/7ac172e2103ac5d88cf680563ca07eba4006cfa2
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily <git@emilylange.de>
---
 pkgs/servers/miniflux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index 1ef74ea618d53..beaa6f9de9149 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -14,7 +14,7 @@ in buildGoModule {
     sha256 = "sha256-SJw9C6s2JaI2AOVDazn1+N23Yp+Ul5P239tdAzXOxv4=";
   };
 
-  vendorHash = "sha256-Oe7el4tE/gwI6qL/fjJgnv1jbNSKrCnq1nBq+dD7Gik=";
+  vendorHash = "sha256-t1wFxXws3411/ZVNF6D4g7hDCSbmpCJhh8JCJ4QJdn4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
