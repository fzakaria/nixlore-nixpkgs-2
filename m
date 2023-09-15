From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frr: add mgmtd to service list
Date: Fri, 15 Sep 2023 08:48:22 +0000
Message-ID: <255250.patch.8e5d42e8e93a@nixpkgs.nixlore.dev>
In-Reply-To: <255250@nixpkgs.nixlore.dev>
References: <255250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255250/commits/8e5d42e8e93a9a67ef8aea7e07d1bc23277ae86b
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mgmtd is a new service in frr >= 9.0.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/services/networking/frr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
index d350fe3548ae..8488a4e4ef48 100644
--- a/nixos/modules/services/networking/frr.nix
+++ b/nixos/modules/services/networking/frr.nix
@@ -23,6 +23,7 @@ let
     "pbr"
     "bfd"
     "fabric"
+    "mgmt"
   ];
 
   allServices = services ++ [ "zebra" ];
