From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shuriken: use libsForQt5.callPackage
Date: Fri, 17 Feb 2023 18:08:51 +0000
Message-ID: <216837.patch.6ab311b954e3@nixpkgs.nixlore.dev>
In-Reply-To: <216837@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837/commits/6ab311b954e3c4b794dcb4fb2b7561cbcb021628
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a10224debd6a..09e607d90984 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29583,7 +29583,7 @@ with pkgs;
 
   sherlock = callPackage ../tools/security/sherlock { };
 
-  shuriken = callPackage ../applications/audio/shuriken { };
+  shuriken = libsForQt5.callPackage ../applications/audio/shuriken { };
 
   rhythmbox = callPackage ../applications/audio/rhythmbox { };
 
