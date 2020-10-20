From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update nixos/modules/virtualisation/vagrant-guest.nix
Date: Tue, 20 Oct 2020 04:33:18 +0000
Message-ID: <101120.patch.0fdad4ee81fc@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/0fdad4ee81fcb862880d092e1dc13b5d70fe01de
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/modules/virtualisation/vagrant-guest.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vagrant-guest.nix b/nixos/modules/virtualisation/vagrant-guest.nix
index 4778fd318910..dff4ebb2049b 100644
--- a/nixos/modules/virtualisation/vagrant-guest.nix
+++ b/nixos/modules/virtualisation/vagrant-guest.nix
@@ -31,8 +31,7 @@
     ];
   };
 
-  security.sudo.configFile =
-    ''
+  security.sudo.configFile = ''
       Defaults:root,%wheel env_keep+=LOCALE_ARCHIVE
       Defaults:root,%wheel env_keep+=NIX_PATH
       Defaults:root,%wheel env_keep+=TERMINFO_DIRS
