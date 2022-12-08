From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] use mkAliasOptionModule
Date: Thu, 08 Dec 2022 20:31:58 +0000
Message-ID: <205181.patch.5a8776f04d6d@nixpkgs.nixlore.dev>
In-Reply-To: <205181@nixpkgs.nixlore.dev>
References: <205181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205181/commits/5a8776f04d6de39edade4cb40ae1d3f254ecdbdb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 7f426a7b0348..9e6ce8f8e464 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -383,7 +383,7 @@ in {
   };
 
   imports = [
-    (mkRenamedOptionModule
+    (mkAliasOptionModule
       [ "networking" "networkmanager" ]
       [ "services" "networkmanager" ])
   ];
