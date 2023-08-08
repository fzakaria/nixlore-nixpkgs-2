From: "ISibboI" <isibboi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add missing coreutils to nixos-install.
Date: Tue, 08 Aug 2023 15:08:14 +0000
Message-ID: <247951.patch.788c6aeb74a9@nixpkgs.nixlore.dev>
In-Reply-To: <247951@nixpkgs.nixlore.dev>
References: <247951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247951/commits/788c6aeb74a96cce607c4bf73f52d0f134c89455
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/241356
---
 nixos/modules/installer/tools/tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 4dce4f998052..ebd7f6126897 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -26,6 +26,7 @@ let
       pkgs.jq
       nixos-enter
       pkgs.util-linuxMinimal
+      pkgs.coreutils # we need rmdir
     ];
   };
 
