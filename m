From: "Jack Connors" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: add vintagestory-experimental to all-packages
Date: Mon, 07 Aug 2023 03:35:15 +0000
Message-ID: <247641.patch.9d34b76ed5f2@nixpkgs.nixlore.dev>
In-Reply-To: <247641@nixpkgs.nixlore.dev>
References: <247641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247641/commits/9d34b76ed5f2e8b2a90e887a9b386ec43859e798
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when adding the experimental option in #243996 we never added the variation to all-packages
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb0227923c81..d89913396f62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37235,6 +37235,8 @@ with pkgs;
 
   vintagestory = callPackage ../games/vintagestory { };
 
+  vintagestory-experimental = callPackage ../games/vintagestory { experimental = true; };
+
   ckan = callPackage ../games/ckan { };
 
   cockatrice = libsForQt5.callPackage ../games/cockatrice {  };
