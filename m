From: "Caleb Chase" <caleb@chasecaleb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portunus: fix maintainers bug
Date: Sat, 03 Sep 2022 03:27:40 +0000
Message-ID: <189544.patch.f8c0d9e66d28@nixpkgs.nixlore.dev>
In-Reply-To: <189544@nixpkgs.nixlore.dev>
References: <189544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189544/commits/f8c0d9e66d28fa45d37f448346529a1da27fe027
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index e82d66516e21..9e34b25e4527 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -284,5 +284,5 @@ in
     ];
   };
 
-  meta.maintainers = [ majewsky ] ++ teams.c3d2.members;
+  meta.maintainers = [ maintainers.majewsky ] ++ teams.c3d2.members;
 }
