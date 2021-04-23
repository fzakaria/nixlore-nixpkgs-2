From: "Matheus de Souza Pessanha" <matheus_pessanha2001@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/all-packages.nix\n Added beekeeper-studio
Date: Fri, 23 Apr 2021 02:55:14 +0000
Message-ID: <120291.patch.fb0ebb6d7f4d@nixpkgs.nixlore.dev>
In-Reply-To: <120291@nixpkgs.nixlore.dev>
References: <120291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120291/commits/fb0ebb6d7f4d681584b52a28fb94304022252487
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d0ae69db6d6..2a4f35079eaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13837,6 +13837,8 @@ in
 
   beecrypt = callPackage ../development/libraries/beecrypt { };
 
+  beekeeper-studio = callPackage ../development/tools/database/beekeeper-studio { };
+
   belcard = callPackage ../development/libraries/belcard { };
 
   belr = callPackage ../development/libraries/belr { };
