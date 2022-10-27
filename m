From: "Patrick Jackson" <patrick@jackson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mullvad-vpn: add patricksjackson to maintainers
Date: Thu, 27 Oct 2022 19:04:37 +0000
Message-ID: <198116.patch.859835268821@nixpkgs.nixlore.dev>
In-Reply-To: <198116@nixpkgs.nixlore.dev>
References: <198116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198116/commits/85983526882146fe131a32af5436ff16e73a6bcb
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mullvad-vpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index a2d1510c3adf..7eb3761aad37 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -57,5 +57,5 @@ with lib;
     };
   };
 
-  meta.maintainers = with maintainers; [ ymarkus ];
+  meta.maintainers = with maintainers; [ patricksjackson ymarkus ];
 }
