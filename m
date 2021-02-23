From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/top-level/all-packages.nix
Date: Tue, 23 Feb 2021 13:24:49 +0000
Message-ID: <114116.patch.8024536fdcbd@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/8024536fdcbde71c3d689227f9eedc0f9c296025
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 181ba865824b..56abe8feab8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25463,7 +25463,7 @@ in
 
   tdrop = callPackage ../applications/misc/tdrop { };
 
-  trafficserver = callPackage ../servers/trafficserver {};
+  trafficserver = callPackage ../servers/trafficserver { };
 
   tre-command = callPackage ../tools/system/tre-command {};
 
