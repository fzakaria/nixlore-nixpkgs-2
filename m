From: "JordiPlayGames" <82941543+JordiPlayGames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update all-packages.nix
Date: Wed, 21 Apr 2021 10:15:10 +0000
Message-ID: <120044.patch.9c007780b38b@nixpkgs.nixlore.dev>
In-Reply-To: <120044@nixpkgs.nixlore.dev>
References: <120044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120044/commits/9c007780b38b5e9245d808e43667c0cee60636fb
X-GitHub-Login: JordiPlayGames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54ab158a9111..f3b2991c822b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -758,7 +758,7 @@ in
   agda-pkg = callPackage ../development/tools/agda-pkg { };
 
   agi = callPackage ../tools/graphics/agi { };
-  
+
   apt = callPackage ../tools/package-management/apt { };
 
   agrep = callPackage ../tools/text/agrep { };
