From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/stdenv/cross/default.nix
Date: Mon, 14 Aug 2023 08:42:59 +0000
Message-ID: <249071.patch.bc21130fd0d8@nixpkgs.nixlore.dev>
In-Reply-To: <249071@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071/commits/bc21130fd0d8f5efa28bc69f3a1a2c02710e666f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/stdenv/cross/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b4b853156797..a5ca4f9500ea 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -79,7 +79,7 @@ in lib.init bootStages ++ [
         ++ lib.optionals
              (hostPlatform.isLinux && !buildPlatform.isLinux)
              [ buildPackages.patchelf ]
-        ++ [ buildPackages.updateAutotoolsGnuConfigScriptsHook ];
+        ;
     }));
   })
 
