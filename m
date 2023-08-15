From: "Okan Celik" <okan@celik.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 2.0.1.16621 -> 2.0.2.16660
Date: Tue, 15 Aug 2023 15:26:49 +0000
Message-ID: <249350.patch.6075cdde4327@nixpkgs.nixlore.dev>
In-Reply-To: <249350@nixpkgs.nixlore.dev>
References: <249350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249350/commits/6075cdde4327edd3bd39f6be61fb3a5fbb9b9b47
X-GitHub-Login: ocelik94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jetbrains-toolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
index f8485132fc78..205ef838203e 100644
--- a/pkgs/applications/misc/jetbrains-toolbox/default.nix
+++ b/pkgs/applications/misc/jetbrains-toolbox/default.nix
@@ -10,11 +10,11 @@
 }:
 let
   pname = "jetbrains-toolbox";
-  version = "2.0.1.16621";
+  version = "2.0.2.16660";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    sha256 = "sha256-FZuoLzouwi3HfTJct+Sh8DNzdzQoEsErBb04SgYrZN0=";
+    sha256 = "sha256-iz9bUkeQZs0k3whRZuIl/KtSn7KlTq1urQ2I+D292MM=";
     stripRoot = false;
   };
 
