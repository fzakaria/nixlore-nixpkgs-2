From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maestral: add natsukium as maintainer
Date: Sun, 04 Jun 2023 01:16:05 +0000
Message-ID: <235871.patch.83ecbc8fdc29@nixpkgs.nixlore.dev>
In-Reply-To: <235871@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871/commits/83ecbc8fdc29c312dbd8808c7a6fc98598f9521f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mainly to handle darwin support
---
 pkgs/development/python-modules/maestral/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index 1b05b00ee9ab..8e4599a214a1 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -124,6 +124,6 @@ buildPythonPackage rec {
     homepage = "https://maestral.app";
     changelog = "https://github.com/samschott/maestral/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg sfrijters ];
+    maintainers = with maintainers; [ natsukium peterhoeg sfrijters ];
   };
 }
